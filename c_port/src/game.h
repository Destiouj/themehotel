#pragma once

#include "../generated/asset_defs.h"

#define WORLD_W          4980.0f
#define WORLD_H          3000.0f
#define TILE_W           60.0f
#define FLOOR_H          60.0f
#define GROUND_Y         2940.0f
#define PERSON_FLOOR_DY  (-5.0f)
#define SECONDS_PER_DAY  2.0f
#define BORDER_INCREASE  240.0f
#define LOAN_PERCENT     0.10f
#define DAYS_TO_STARS    30

#define MAX_BUILDINGS    512
#define MAX_PEOPLE       256
#define MAX_MENU_GUESTS  40
#define MAX_POPUPS       64
#define MAX_FEEDBACK     40
#define MAX_CHART_PTS    240
#define MAX_SAVE_SLOTS   5

// Audio event callback (implemented in main.c)
typedef enum SfxId {
    SFX_BUILD = 0,
    SFX_BUY,
    SFX_CERTIFY,
    SFX_DESTROY,
    SFX_WRONG,
} SfxId;

void app_play_sfx(SfxId id);
void app_play_music(int level_music); // 0=menu, 1=level
void app_set_sound_enabled(int on);
void app_set_music_enabled(int on);
int  app_get_sound_enabled(void);
int  app_get_music_enabled(void);

typedef enum ScreenId {
    SCR_SOUND_PROMPT = 0,
    SCR_MAIN_MENU,
    SCR_GAME,
} ScreenId;

typedef enum ToolMode {
    MODE_SELECT = 0,
    MODE_BUILD,
    MODE_DESTROY,
    MODE_HIRE,
} ToolMode;

typedef enum WindowId {
    WIN_NONE = 0,
    WIN_BUILD,
    WIN_STAFF,
    WIN_LOAN,
    WIN_STAT,
    WIN_COMMENTS,
    WIN_STARS,
    WIN_SAVE,
    WIN_LOAD,
    WIN_CREDITS,
    WIN_ENTER_NAME,
    WIN_WIN,
    WIN_YESNO_MENU,
} WindowId;

typedef enum BuildingType {
    BT_ROOM = 0,
    BT_ROOM_LUX,
    BT_ROOM_LUX_PR,
    BT_RECEPTION,
    BT_LAUNDRY,
    BT_INTERNET,
    BT_CAFE,
    BT_ROOF_CAFE,
    BT_RESTAURANT,
    BT_ELEVATOR,
    BT_SERVICE_ELEVATOR,
    BT_ELEVATOR10,
    BT_GYM,
    BT_BEAUTY,
    BT_POOL,
    BT_ARCADE,
    BT_BOWLING,
    BT_CINEMA,
    BT_DISCO,
    BT_TYPE_COUNT
} BuildingType;

typedef enum BuildCategory {
    CAT_ROOMS = 0,
    CAT_SERVICE,
    CAT_FOOD,
    CAT_ELEVATOR,
    CAT_HEALTH,
    CAT_ENT,
    CAT_COUNT
} BuildCategory;

typedef enum StaffRole {
    ROLE_RECEPTIONIST = 0,
    ROLE_CLEANER,
    ROLE_WAITER,
    ROLE_MECHANIC,
    ROLE_COUNT
} StaffRole;

typedef struct BuildingDef {
    BuildingType type;
    BuildCategory cat;
    const char *key;
    const char *name;
    const char *desc;
    enum SpriteId sprite;
    enum SpriteId shaft_sprite; // elevators only
    enum ButtonId bw_btn;
    int width_tiles;   // exact width in 60px tiles (for grid occupancy)
    int pixel_width;   // actual pixel width (elevators are 40/60px)
    int build_cost;
    int keep_cost;
    int room_price;
    int service_price;
    int star_req;
    int is_guest_room;
    int is_elevator;
    int elev_capacity;
    int elev_staff_only;
    int needs_waiter;
    int needs_receptionist;
    int capacity;
    float door_x;
} BuildingDef;

typedef struct StaffDef {
    StaffRole role;
    const char *name;
    const char *desc;
    int wage;
} StaffDef;

typedef struct StarCriteria {
    int money;
    int rooms;
    int reputation;
} StarCriteria;

typedef struct Building {
    int active;
    int id;
    BuildingType type;
    int floor;        // 0 = ground floor, 1 = 2nd floor, ...
    float x;          // world left X (multiple of 60)
    float w;          // width in pixels
    float cleanness;  // 0..100
    int broken;       // 0/1
    float wear_timer;
    int occupied_by;  // guest person id (for rooms) or -1
    int users_count;
    int assigned_staff; // person id or -1
    int anim_frame_timer;
    float door_open_timer; // >0 while a guest/maid steps through the door
    // Elevator runtime
    int elev_min_floor;
    int elev_max_floor;
    float cabin_floor;   // continuous floor index
    int target_floor;
    int cabin_dir;       // -1 down, 0 idle, +1 up
    float door_timer;
    int passengers;
    int is_elev_master;  // lowest floor segment in contiguous shaft runs cabin
    // Inspector stats (1:1 Room/Service/Reception/ElevatorPropsWindow.as)
    int guests_served;
    int cur_month_income;
    int prev_month_income;
    int cur_month_uses;
    float prev_month_load;
} Building;

typedef enum PersonKind {
    PK_GUEST = 0,
    PK_RECEPTIONIST,
    PK_CLEANER,
    PK_WAITER,
    PK_MECHANIC,
} PersonKind;

typedef enum PersonState {
    PS_WALK_TO_RECEPTION = 0,
    PS_WAIT_CHECKIN,
    PS_WALK_TO_ROOM,
    PS_ENTER_ROOM,
    PS_IN_ROOM,
    PS_EXIT_ROOM,
    PS_WANDER,
    PS_WALK_TO_SERVICE,
    PS_IN_SERVICE,
    PS_WAIT_CHECKOUT,
    PS_LEAVE_HOTEL,
    PS_WAIT_ELEVATOR,
    PS_RIDE_ELEVATOR,
    // Staff states
    PS_STAFF_IDLE,
    PS_STAFF_WALK,
    PS_STAFF_WORK,
} PersonState;

typedef struct Person {
    int active;
    int id;
    PersonKind kind;
    PersonState state;
    PersonState after_elev_state;
    PersonState after_door_state;
    float x;
    int floor;
    float target_x;
    int target_floor;
    int target_building; // building id or -1
    int room_id;         // assigned guest room id or -1
    int entering_room;   // room building id while stepping through doorway (1:1 PersonGraphic.as!)
    int elev_id;         // elevator master id currently riding/waiting
    float timer;
    float wander_x;
    float wander_pause;
    float stay_timer;
    float service_cooldown;
    float satisfaction;  // 0..100
    int checked_in;
    int facing_right;
    int fired;           // 1:1 StaffPropsWindow.as: marked fired, walks out of hotel!
    int money_spent;
    int checkin_day;
    int hired_year, hired_month, hired_dom;
    float anim_time;
    enum SpriteId anim;
    float r, g, b;       // subtle shirt/appearance tint
    int preferred_tier;  // 0=Room, 1=Lux, 2=PrLux
    // 1:1 modular appearance (PersonAppearance.as)
    int hair, torso, head, leg, bag, has_bag;
} Person;

typedef struct MenuGuest {
    int active;
    float x, y;
    float speed;     // 100..150 px/s
    int going_right; // 1 = left->right, 0 = right->left (flip_x)
    int layer;       // depth sort 100..500
    float anim_time;
    int hair, torso, head, leg, bag;
} MenuGuest;

typedef struct FloatPopup {
    int active;
    float x, y;
    float life;
    char text[32];
    unsigned int color;
} FloatPopup;

typedef struct FeedbackMsg {
    char text[96];
    int good; // 1=green/positive, 0=red/negative, 2=neutral
    int day;
} FeedbackMsg;

typedef struct ChartPt {
    int day;
    float money;
    int guests;
    float reputation;
} ChartPt;

typedef struct SaveMeta {
    int exists;
    char hotel_name[48];
    int money;
    int stars;
    int day;
    int year, month, dom;
    int rooms;
} SaveMeta;

typedef struct GameState {
    ScreenId screen;
    WindowId open_win;
    ToolMode mode;
    BuildCategory build_cat;
    int build_cat_selected;
    BuildingType build_type;
    int has_build_type;
    StaffRole hire_role;
    int hire_role_ready;
    int hire_hair, hire_torso, hire_head, hire_leg, hire_bag;
    int tutorial_step; // 0=done, 1=welcome, 2=reception, 3=staff, 4=room, 5=skip confirm
    int tip_active;    // 1 = Tip_07 low-budget helper tip visible
    int low_budget_tip_shown;

    // Camera (world coordinates at stage center)
    float cam_x, cam_y;
    float zoom; // 0.5f, 1.0f, 1.5f
    int speed;  // 0=pause, 1, 2, 4

    // Game status (1:1 with GameStatus.as)
    char hotel_name[48];
    double money;
    int day;
    int year, month, dom;
    float day_timer;
    float reputation; // 0..1000
    int stars;        // 0..5
    float time_since_stars;
    float time_star_criteria_met;
    int left_border_steps;
    int right_border_steps;
    double loan_size;
    double borrowed_money;
    double cur_month_income;
    double cur_month_cost;
    double prev_month_income;
    double prev_month_cost;
    int won;

    // World entities
    int next_id;
    Building buildings[MAX_BUILDINGS];
    Person people[MAX_PEOPLE];
    MenuGuest menu_guests[MAX_MENU_GUESTS];
    float menu_spawn_timer;
    FloatPopup popups[MAX_POPUPS];
    FeedbackMsg feedbacks[MAX_FEEDBACK];
    int feedback_count;
    ChartPt chart[MAX_CHART_PTS];
    int chart_count;

    // Timers
    float spawn_timer;
    float autosave_timer;
    float autosave_flash;
    float anim_clock;
    float hover_wx, hover_wy;
    int hover_floor;
    float hover_snap_x;
    int hover_valid;
    int selected_building; // building id or -1
    int selected_person;   // person id or -1
    int hover_person;      // person id or -1

    // UI transient state
    char name_input[48];
    char toast[96];
    float toast_timer;
    int load_from_menu;
} GameState;

extern const BuildingDef g_building_defs[BT_TYPE_COUNT];
extern const StaffDef g_staff_defs[ROLE_COUNT];
extern const StarCriteria g_star_criteria[6];

extern GameState g_game;

void game_init(void);
void game_new_hotel(const char *name);
void game_update(float dt);

// Economy & rules (1:1 Config.as formulas)
float game_left_border_x(void);
float game_right_border_x(void);
int   game_border_expand_price(void);
int   game_expand_border(int left_side);
int   game_max_loan(void);
int   game_total_guest_rooms(void);
int   game_guest_count(void);
int   game_staff_count(StaffRole role);
void  game_begin_hire_mode(StaffRole role);
int   game_can_place_staff(float wx, int floor);
int   game_place_staff_at(StaffRole role, float wx, int floor);
int   game_hire_staff(StaffRole role);
int   game_fire_staff(StaffRole role);
int   game_take_loan(int amount);
int   game_repay_loan(int amount);
void  game_add_money(double delta, float wx, float wy, int show_popup);
void  game_add_feedback(const char *msg, int good);

// World manipulation
int   game_can_place(BuildingType type, float snap_x, int floor);
int   game_place_building(BuildingType type, float snap_x, int floor);
int   game_destroy_at(float wx, float wy);
int   game_destroy_by_id(int id);
int   game_find_building_at(float wx, float wy);
int   game_find_person_at(float wx, float wy);
int   game_fire_person_by_id(int id);
Building *game_get_building_by_id(int id);
Person   *game_get_person_by_id(int id);
void  game_recompute_elevators(void);
void  game_set_zoom(float z);
void  game_set_cam_follow(int on);
int   game_get_cam_follow(void);
void  game_clamp_camera(void);
void  game_screen_to_world(float sx, float sy, float *wx, float *wy);

// Save / Load (slot 1..4; 4 = autosave)
int   game_save_slot(int slot);
int   game_load_slot(int slot);
SaveMeta game_peek_slot(int slot);
void  game_format_date(char *buf, int bufsz);
