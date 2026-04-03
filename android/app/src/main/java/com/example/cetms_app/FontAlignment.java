package com.example.cetms_app;

public class FontAlignment {
    public static String alignCenterSize1(String data){
        int data_length = data.length();
        if((data_length == 1) || (data_length == 2)){
            data = "                  "+data;
        }else if((data_length == 3) || (data_length == 4)){
            data = "                 "+data;
        }else if((data_length == 5) || (data_length == 6)){
            data = "                "+data;
        }else if((data_length == 7) || (data_length == 8)){
            data = "               "+data;
        }else if((data_length == 9) || (data_length == 10)){
            data = "              "+data;
        }else if((data_length == 11) || (data_length == 12)){
            data = "             "+data;
        }else if((data_length == 13) || (data_length == 14)){
            data = "            "+data;
        }else if((data_length == 15) || (data_length == 16)){
            data = "           "+data;
        }else if((data_length == 17) || (data_length == 18)){
            data = "          "+data;
        }else if((data_length == 19) || (data_length == 20)){
            data = "         "+data;
        }else if((data_length == 21) || (data_length == 22)){
            data = "        "+data;
        }else if((data_length == 23) || (data_length == 24)){
            data = "       "+data;
        }else if((data_length == 25) || (data_length == 26)){
            data = "      "+data;
        }else if((data_length == 27) || (data_length == 28)){
            data = "     "+data;
        }else if((data_length == 29) || (data_length == 30)){
            data = "    "+data;
        }else if((data_length == 31) || (data_length == 32)){
            data = "   "+data;
        }else if((data_length == 33) || (data_length == 34)){
            data = "  "+data;
        }else if((data_length == 35) || (data_length == 36)){
            data = " "+data;
        }else if((data_length == 37) || (data_length == 38)){
            data = ""+data;
        }else{
            data = data;
        }
        return data;
    }

    public static String alignCenterSize2(String data){
        int data_length = data.length();
        if(data_length == 1){
            data = "              "+data;//14
        }
        else if((data_length == 2) || data_length == 3){
            data = "             "+data;//13
        }
        else if((data_length == 4) || (data_length == 5)){
            data = "            "+data;//12
        }
        else if((data_length == 6) || (data_length == 7)){
            data = "           "+data;//11
        }
        else if((data_length == 8) || (data_length == 9)){
            data = "          "+data;//10
        }
        else if((data_length == 10) || (data_length == 11)){
            data = "         "+data;//9
        }
        else if((data_length == 12) || (data_length == 13)){
            data = "        "+data;//8
        }
        else if((data_length == 14) || (data_length == 15)){
            data = "       "+data;//7
        }
        else if((data_length == 16) || (data_length == 17)){
            data = "      "+data;//6
        }
        else if((data_length == 18) || (data_length == 19)){
            data = "     "+data;//5
        }
        else if((data_length == 20) || (data_length == 21)){
            data = "    "+data;//4
        }
        else if((data_length == 22) || (data_length == 23)){
            data = "   "+data;//3
        }
        else if((data_length == 24) || (data_length == 25)){
            data = "  "+data;//2
        }
        else if((data_length == 26) || (data_length == 27)){
            data = " "+data;//1
        }
        else{
            data = data;
        }
        return data;
    }

    public static String alignCenterSize3(String data){
        int data_length = data.length();
        if((data_length == 1) || (data_length == 2)){
            data = "          "+data;//10
        }else if(data_length == 3 ||data_length == 4){
            data = "         "+data;//9
        }else if(data_length == 5 || data_length == 6){
            data = "        "+data;
        }else if(data_length == 7 || data_length == 8){
            data = "       "+data;
        }else if(data_length == 9 || data_length == 10){
            data = "      "+data;
        }else if(data_length == 11 || data_length == 12){
            data = "     "+data;
        }else if(data_length == 13 || data_length == 14){
            data = "    "+data;
        }else if(data_length == 15 || data_length == 16){
            data = "   "+data;
        }else if(data_length == 17 || data_length == 18){
            data = "  "+data;
        }else if(data_length == 19 || data_length == 20){
            data = " "+data;
        }else{
            data = data;
        }
        return data;
    }

    public static String alignRightSize2T(String data){
        int data_length = data.length();
        if(data.length() == 1){
            data = "                  "+data;//18
        }
        else if(data.length() == 2){
            data = "                 "+data;//17
        }
        else if(data.length() == 3){
            data = "                "+data;//16
        }
        else if(data.length() == 4){
            data = "              "+data;//15
        }
        else if(data.length() == 5){
            data = "             "+data;//14
        }
        else if(data.length() == 6){
            data = "            "+data;//13
        }
        else if(data.length() == 7){
            data = "           "+data;//12
        }
        else if(data.length() == 8){
            data = "           "+data;//11
        }
        else if(data.length() == 9){
            data = "          "+data;//10
        }
        else if(data.length() == 10){
            data = "         "+data;//9
        }
        else if(data.length() == 11){
            data = "        "+data;//8
        }
        else if(data.length() == 12){
            data = "       "+data;//7
        }
        else{
            data="      "+data;
        }
        return data;
    }
    public static String alignRightSize2(String data){
        int data_length = data.length();
        if(data.length() == 1){
            data = "                  "+data;//18
        }
        else if(data.length() == 2){
            data = "                 "+data;//17
        }
        else if(data.length() == 3){
            data = "                "+data;//16
        }
        else if(data.length() == 4){
            data = "              "+data;//15
        }
        else if(data.length() == 5){
            data = "             "+data;//14
        }
        else if(data.length() == 6){
            data = "             "+data;//13
        }
        else if(data.length() == 7){
            data = "            "+data;//12
        }
        else if(data.length() == 8){
            data = "           "+data;//11
        }
        else if(data.length() == 9){
            data = "          "+data;//10
        }
        else if(data.length() == 10){
            data = "         "+data;//9
        }
        else if(data.length() == 11){
            data = "        "+data;//8
        }
        else if(data.length() == 12){
            data = "       "+data;//7
        }
        else{
            data="      "+data;
        }
        return data;
    }
    public static String alignRightSize222(String data){

        int data_length = data.length();

        if(data.length() == 1){
            data = "                 "+data;//18
        }
        else if(data.length() == 2){
            data = "                "+data;//17
        }
        else if(data.length() == 3){
            data = "               "+data;//16
        }
        else if(data.length() == 4){
            data = "             "+data;//15
        }
        else if(data.length() == 5){
            data = "            "+data;//14
        }
        else if(data.length() == 6){
            data = "            "+data;//13
        }
        else if(data.length() == 7){
            data = "           "+data;//12
        }
        else if(data.length() == 8){
            data = "          "+data;//11
        }
        else if(data.length() == 9){
            data = "         "+data;//10
        }
        else if(data.length() == 10){
            data = "        "+data;//9
        }
        else if(data.length() == 11){
            data = "       "+data;//8
        }
        else if(data.length() == 12){
            data = "      "+data;//7
        }
        else{
            data="     "+data;
        }

        return data;
    }
    public static String alignRightSize22(String data){

        int data_length = data.length();

        if(data.length() == 1){
            data = "                  "+data;//18
        }
        else if(data.length() == 2){
            data = "                 "+data;//17
        }
        else if(data.length() == 3){
            data = "                "+data;//16
        }
        else if(data.length() == 4){
            data = "               "+data;//15
        }
        else if(data.length() == 5){
            data = "              "+data;//14
        }
        else if(data.length() == 6){
            data = "             "+data;//13
        }
        else if(data.length() == 7){
            data = "            "+data;//12
        }
        else if(data.length() == 8){
            data = "           "+data;//11
        }
        else if(data.length() == 9){
            data = "          "+data;//10
        }
        else if(data.length() == 10){
            data = "         "+data;//9
        }
        else if(data.length() == 11){
            data = "        "+data;//8
        }
        else if(data.length() == 12){
            data = "       "+data;//7
        }
        else{
            data="      "+data;
        }

        return data;
    }
    public static String alignRightSizeemi(String data){

        int data_length = data.length();

        if(data.length() == 1){
            data = "               "+data;//18
        }
        else if(data.length() == 2){
            data = "              "+data;//17
        }
        else if(data.length() == 3){
            data = "             "+data;//16
        }
        else if(data.length() == 4){
            data = "            "+data;//15
        }
        else if(data.length() == 5){
            data = "           "+data;//14
        }
        else if(data.length() == 6){
            data = "          "+data;//13
        }
        else if(data.length() == 7){
            data = "         "+data;//12
        }
        else if(data.length() == 8){
            data = "        "+data;//11
        }
        else if(data.length() == 9){
            data = "       "+data;//10
        }
        else if(data.length() == 10){
            data = "      "+data;//9
        }
        else if(data.length() == 11){
            data = "     "+data;//8
        }
        else if(data.length() == 12){
            data = "    "+data;//7
        }
        else{
            data="   "+data;
        }

        return data;
    }
    public static String alignRightSizedgereward(String data){

        int data_length = data.length();

        if(data.length() == 1){
            data = "             "+data;//18
        }
        else if(data.length() == 2){
            data = "            "+data;//17
        }
        else if(data.length() == 3){
            data = "           "+data;//16
        }
        else if(data.length() == 4){
            data = "          "+data;//15
        }
        else if(data.length() == 5){
            data = "         "+data;//14
        }
        else if(data.length() == 6){
            data = "        "+data;//13
        }
        else if(data.length() == 7){
            data = "       "+data;//12
        }
        else if(data.length() == 8){
            data = "      "+data;//11
        }
        else if(data.length() == 9){
            data = "     "+data;//10
        }
        else if(data.length() == 10){
            data = "    "+data;//9
        }
        else if(data.length() == 11){
            data = "   "+data;//8
        }
        else if(data.length() == 12){
            data = "  "+data;//7
        }
        else{
            data=" "+data;
        }

        return data;
    }
    public static String leftRightAlignment(String leftValue,String rightValue){
        String data = null;
        int left_length = leftValue.length();
        int right_length = rightValue.length();

        switch (left_length){
            case 4:
                if(right_length == 1){
                    data = leftValue+"                                 "+rightValue;//33
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                                "+rightValue;//32
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                               "+rightValue;//31
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                              "+rightValue;//30
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                             "+rightValue;//29
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 5:
                if(right_length == 1){
                    data = leftValue+"                                "+rightValue;//32
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                               "+rightValue;//31
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                              "+rightValue;//30
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                             "+rightValue;//29
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 6:
                if(right_length == 1){
                    data = leftValue+"                               "+rightValue;//31
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                              "+rightValue;//30
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                             "+rightValue;//29
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 7:
                if(right_length == 1){
                    data = leftValue+"                              "+rightValue;//30
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                             "+rightValue;//29
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 8:
                if(right_length == 1){
                    data = leftValue+"                             "+rightValue;//29
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 9:
                if(right_length == 1){
                    data = leftValue+"                            "+rightValue;//28
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else{
                    data = leftValue+"        "+rightValue;
                    break;
                }

            case 10:
                if(right_length == 1){
                    data = leftValue+"                           "+rightValue;//27
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else{
                    data = leftValue+"       "+rightValue;
                    break;
                }
            case 11:
                if(right_length == 1){
                    data = leftValue+"                          "+rightValue;//26
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else{
                    data = leftValue+"      "+rightValue;
                    break;
                }
            case 12:
                if(right_length == 1){
                    data = leftValue+"                         "+rightValue;//25
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else{
                    data = leftValue+"     "+rightValue;
                    break;
                }
            case 13:
                if(right_length == 1){
                    data = leftValue+"                        "+rightValue;//24
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else{
                    data = leftValue+"    "+rightValue;
                    break;
                }
            case 14:
                if(right_length == 1){
                    data = leftValue+"                       "+rightValue;//23
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else{
                    data = leftValue+"   "+rightValue;
                    break;
                }
            case 15:
                if(right_length == 1){
                    data = leftValue+"                      "+rightValue;//22
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else{
                    data = leftValue+"  "+rightValue;
                    break;
                }
            case 16:
                if(right_length == 1){
                    data = leftValue+"                     "+rightValue;//21
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+"  "+rightValue;//2
                    break;
                }
                else{
                    data = leftValue+"  "+rightValue;
                    break;
                }
            case 17:
                if(right_length == 1){
                    data = leftValue+"                    "+rightValue;//20
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+"  "+rightValue;//2
                    break;
                }
                else if(right_length == 20){
                    data = leftValue+" "+rightValue;//1
                    break;
                }
                else{
                    data = leftValue+""+rightValue;
                    break;
                }
            case 18:
                if(right_length == 1){
                    data = leftValue+"                   "+rightValue;//19
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+"  "+rightValue;//2
                    break;
                }
                else if(right_length == 19){
                    data = leftValue+" "+rightValue;//1
                    break;
                }
                else{
                    data = leftValue+""+rightValue;
                    break;
                }
            case 19:
                if(right_length == 1){
                    data = leftValue+"                  "+rightValue;//18
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+"  "+rightValue;//2
                    break;
                }
                else if(right_length == 18){
                    data = leftValue+" "+rightValue;//1
                    break;
                }
                else{
                    data = leftValue+""+rightValue;
                    break;
                }
            case 20:
                if(right_length == 1){
                    data = leftValue+"                 "+rightValue;//17
                    break;
                }
                else if(right_length == 2){
                    data = leftValue+"                "+rightValue;//16
                    break;
                }
                else if(right_length == 3){
                    data = leftValue+"               "+rightValue;//15
                    break;
                }
                else if(right_length == 4){
                    data = leftValue+"              "+rightValue;//14
                    break;
                }
                else if(right_length == 5){
                    data = leftValue+"             "+rightValue;//13
                    break;
                }
                else if(right_length == 6){
                    data = leftValue+"            "+rightValue;//12
                    break;
                }
                else if(right_length == 7){
                    data = leftValue+"           "+rightValue;//11
                    break;
                }
                else if(right_length == 8){
                    data = leftValue+"          "+rightValue;//10
                    break;
                }
                else if(right_length == 9){
                    data = leftValue+"         "+rightValue;//9
                    break;
                }
                else if(right_length == 10){
                    data = leftValue+"        "+rightValue;//8
                    break;
                }
                else if(right_length == 11){
                    data = leftValue+"       "+rightValue;//7
                    break;
                }
                else if(right_length == 12){
                    data = leftValue+"      "+rightValue;//6
                    break;
                }
                else if(right_length == 13){
                    data = leftValue+"     "+rightValue;//5
                    break;
                }
                else if(right_length == 14){
                    data = leftValue+"    "+rightValue;//4
                    break;
                }
                else if(right_length == 15){
                    data = leftValue+"   "+rightValue;//3
                    break;
                }
                else if(right_length == 16){
                    data = leftValue+"  "+rightValue;//2
                    break;
                }
                else if(right_length == 17){
                    data = leftValue+" "+rightValue;//1
                    break;
                }
                else{
                    data = leftValue+""+rightValue;
                    break;
                }

            default:
                data = leftValue+"     "+rightValue;
                break;

        }
        return data;
    }
    public static String alignRightSize6(String data){

        int data_length = data.length();

        if(data_length == 1){
            data = "            "+data;//13
        }
        else if(data_length == 2){
            data = "           "+data;//12
        }
        else if(data_length == 3){
            data = "          "+data;//11
        }
        else if(data_length == 4){
            data = "         "+data;//10
        }
        else if(data_length == 5){
            data = "        "+data;//9
        }
        else if(data_length == 6){
            data = "       "+data;//8
        }
        else if(data_length == 7){
            data = "      "+data;//7
        }
        else if(data_length == 8){
            data = "     "+data;//6
        }
        else if(data_length == 9){
            data = "    "+data;//5
        }
        else if(data_length == 10){
            data = "   "+data;//4
        }
        else if(data_length == 11){
            data = "  "+data;//3
        }
        else if(data_length == 12){
            data = " "+data;//2
        }
        else{
            data = ""+data;
        }
        return data;
    }
    public static String alignRightSize7(String data){

        int data_length = data.length();

        if(data_length == 1){
            data = "          "+data;//13
        }
        else if(data_length == 2){
            data = "         "+data;//12
        }
        else if(data_length == 3){
            data = "        "+data;//11
        }
        else if(data_length == 4){
            data = "       "+data;//10
        }
        else if(data_length == 5){
            data = "      "+data;//9
        }
        else if(data_length == 6){
            data = "     "+data;//8
        }
        else if(data_length == 7){
            data = "    "+data;//7
        }
        else if(data_length == 8){
            data = "   "+data;//6
        }
        else if(data_length == 9){
            data = "  "+data;//5
        }
        else if(data_length == 10){
            data = " "+data;//4
        }
        else if(data_length == 11){
            data = " "+data;//3
        }
        else if(data_length == 12){
            data = " "+data;//2
        }
        else{
            data = ""+data;
        }
        return data;
    }
    public static String alignRightSize5(String data){

        int data_length = data.length();

        if(data_length == 1){
            data = "             "+data;//13
        }
        else if(data_length == 2){
            data = "            "+data;//12
        }
        else if(data_length == 3){
            data = "           "+data;//11
        }
        else if(data_length == 4){
            data = "          "+data;//10
        }
        else if(data_length == 5){
            data = "         "+data;//9
        }
        else if(data_length == 6){
            data = "        "+data;//8
        }
        else if(data_length == 7){
            data = "       "+data;//7
        }
        else if(data_length == 8){
            data = "      "+data;//6
        }
        else if(data_length == 9){
            data = "     "+data;//5
        }
        else if(data_length == 10){
            data = "    "+data;//4
        }
        else if(data_length == 11){
            data = "   "+data;//3
        }
        else if(data_length == 12){
            data = "  "+data;//2
        }
        else{
            data = " "+data;
        }
        return data;
    }
    public static String leftRightAlignmentSize2(String leftValue,String rightValue){
        String data = null;
        int left_length = leftValue.length();
        int right_length = rightValue.length();

        switch (left_length){
            case 10:
                if(right_length == 1){
                    data = leftValue+"                  "+rightValue;//28
                    break;
                } else if(right_length == 2){
                    data = leftValue+"                 "+rightValue;//27
                    break;
                }else if(right_length == 3){
                    data = leftValue+"                "+rightValue;//26
                    break;
                }else if(right_length == 4){
                    data = leftValue+"               "+rightValue;//25
                    break;
                }else if(right_length == 5){
                    data = leftValue+"              "+rightValue;//24
                    break;
                }else if(right_length == 6){
                    data = leftValue+"             "+rightValue;//23
                    break;
                }else if(right_length == 7){
                    data = leftValue+"            "+rightValue;//22
                    break;
                }else if(right_length == 8){
                    data = leftValue+"           "+rightValue;//21
                    break;
                }else if(right_length == 9){
                    data = leftValue+"          "+rightValue;//20
                    break;
                }else if(right_length == 10){
                    data = leftValue+"         "+rightValue;//19
                    break;
                }else if(right_length == 11){
                    data = leftValue+"        "+rightValue;//18
                    break;
                }else if(right_length == 12){
                    data = leftValue+"       "+rightValue;//17
                    break;
                }else if(right_length == 13){
                    data = leftValue+"      "+rightValue;//16
                    break;
                }else if(right_length ==14){
                    data = leftValue+"     "+rightValue;//15
                    break;
                }else if(right_length == 15){
                    data = leftValue+"    "+rightValue;//14
                    break;
                }else if(right_length == 16){
                    data = leftValue+"   "+rightValue;//13
                    break;
                }else if(right_length == 17){
                    data = leftValue+"  "+rightValue;//12
                    break;
                }else {
                    data = leftValue+" "+rightValue;//11
                    break;
                }
            default:
                break;
        }

        return data;
    }
}
