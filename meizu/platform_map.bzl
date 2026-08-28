_platform_map = {
    "pineapple": {
        "dtb_list": [
            {"name": "meizu21pro-pineapple-v1.dtb"},
            {"name": "meizu21pro-pineapple-v2.dtb"},
        ],
        "dtbo_list": [
            {
                "name": "meizu21pro-overlay-{}{}.dtbo".format(
                    "0" if index < 10 else "",
                    index,
                ),
            }
            for index in range(40)
        ],
    },
}

def get_dtb_list(target):
    return [entry["name"] for entry in _platform_map.get(target, {}).get("dtb_list", [])]

def get_dtbo_list(target):
    return [entry["name"] for entry in _platform_map.get(target, {}).get("dtbo_list", [])]
