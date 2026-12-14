# storage data
data merge storage tutu:io {\
    in:{},\
    out:{}\
    }
data merge storage tutu_: {\
    transform:{\
        in:{\
            origin:[0f,0f,0f],\
            transformation:{\
                right_rotation:[0f,0f,0f,1f],\
                left_rotation:[0f,0f,0f,1f],\
                translation:[0f,0f,0f],\
                scale:[1f,1f,1f],\
            }\
        },\
        out:{\
            right_rotation:[0f,0f,0f,1f],\
            left_rotation:[0f,0f,0f,1f],\
            translation:[0f,0f,0f],\
            scale:[1f,1f,1f],\
        }\
    },\
    rotate:{\
        in:{\
            origin:[0f,0f,0f],\
            rotation:[0f,0f,0f,1f],\
            transformation:{\
                right_rotation:[0f,0f,0f,1f],\
                left_rotation:[0f,0f,0f,1f],\
                translation:[0f,0f,0f],\
                scale:[1f,1f,1f],\
            }\
        },\
        out:{\
            right_rotation:[0f,0f,0f,1f],\
            left_rotation:[0f,0f,0f,1f],\
            translation:[0f,0f,0f],\
            scale:[1f,1f,1f],\
        }\
    },\
    math:{\
        dot:{in:{a:[0f,0f,0f],b:[0f,0f,0f]},out:0f},\
        vecrot:{in:{vec:[0f,0f,0f],quat:[0f,0f,0f,1f]},out:[0f,0f,0f]},\
        quatmul:{in:{q1:[0f,0f,0f,1f],q2:[0f,0f,0f,1f]},out:[0f,0f,0f,1f]},\
        atan2:{in:{a:0f,b:0f},out:0f},\
        asin:{in:0f,out:0f},\
    },\
    convert:{\
        ang2axang:{in:[0f,0f,0f],out:{axis:[0f,0f,0f],angle:0f}},\
        ang2quat:{in:[0f,0f,0f],out:[0f,0f,0f,1f]},\
        axang2ang:{in:{axis:[0f,0f,0f],angle:0f},out:[0f,0f,0f]},\
        axang2quat:{in:{axis:[0f,0f,0f],angle:0f},out:[0f,0f,0f,1f]},\
        quat2ang:{in:[0f,0f,0f,1f],out:[0f,0f,0f]},\
        quat2axang:{in:[0f,0f,0f,1f],out:{axis:[0f,0f,0f],angle:0f}},\
    },\
    num:{\
        inff:0f,\
        -inff:0f,\
        nanf:0f,\
    },\
}

# load special values
function tutu_:assets/num