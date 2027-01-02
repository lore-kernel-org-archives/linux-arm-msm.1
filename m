Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874303;
	b=v/AuEX2RWdxTVvRCt4bNfaOj1uNPVRFKhgbfXI/l/MWb4QIbBjBOhhRehsgIlj1An8AB
	 4DNbGOGAl65s5uUDWQaae3hlyHmgGxIuRa2wJ/MGENbb4WUhHlx/wBiOIax9xAioNIxU0
	 k+Be552QFWnaqlYld0BSZXa/4dpqCBNVYHTH5sgJfe0321s7pTRyHj3S8JZIbjoAMn7TS
	 ErrFsyMXPjBlx9Cdtp+tnPy9XfvgfSmIX8uVV9u4ShG6b/+/1pRyQeILZ7yAduV3lJh/F
	 2l0M4Olc4CC84dQ+QANUFYM5T9VG/NEmGOKOLnapnVlAcPc8/5FS7NPU1bOCg3Qgg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
	b=rFhh/WKXoo8A+VVeUpgfmRF1zV8QQWdLF65RwfuWAoGOXxI+/T0DScvZTJfJta/OHKSU
	 RK+8qsxrNjthdFbQu0KKOT54Z7J06u7Dfmdfqs0Tj8EwqOnYQBeaX2wR8+b7w7ieKMdmu
	 WpAMG3Jjq95/sQUfpoTxMXpAi+9e2By7EYjt57m9HSlXTDXifioNa7E1hXQiQZtmf0nKQ
	 1QW0UjY0us0sqzM9ISbGo68ueAapVabQ2aMVe6FjXA+FlP9AGBeiIUNct6gJlb8eixMYQ
	 +3RoWt9bmE4VLYU/zpiNdC1Hh+uPXVQkMDqv5xzRPk5mdUasFlLNWtb3fazuMF4Y9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5D2606A684
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5D2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026l3Hl3305934
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxpknghre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so7833162a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=IAkkFnrsMvksWITr5Kt9LId8FER35lnLFE5/J1xzdoKq3Bnyss9ZRNiSUdBE9F9VNJ
         TTCEDXPbJXd3GWsaRz62ER8hPLJHpZJE5vjg0Wr+8Bs8hMyUQj2CUg395aeU74cb5vyU
         40cMMtpGJXU3xFf2Fx8t07P5iQXwXXvl9BfxeMoU17HGPvatLSXmvxwP4mB5hk/T1rys
         OJS/IdwXNOIVBDHpj5Wtfshdy4aLKde9mF2pOyiyDsYpnK2f2mBQ6JRtuI8YKop9BwMp
         zypy8FOS5PqP5JoJWkWzk7b/D6jk/Sun2K/8cO7MggdOapmYjLYINcg+G0dByym+ddM5
         d7ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=HIQOC3JvMRJcuRsdBbzxgvWRYurwkTCwTKi4Oah7ThFaqz8qLRbET04vdPl2ZhhuYT
         HUO9sjGo8klKBVqa9sIFDQwG3UYzBMJYtGfJuu+1//XNy0qiroDMVpRg1y/dmb9dxmR5
         ACYPHJQtvY6VAYLYhsdr5VXLtigfAxbySFAW51gemn9u3JeC3+b5UOz5UnvtxmoY1zlL
         J7VotkWo40Ymf4HcgZBNXXdGp1tJ3ncbsPtPlF8tshwE8AkihM8qSkS/0REOiiIQGG2I
         VYsFVBqcB7LlBgGdrGLi0zFB5g2gZ1w3JNw9iggZP6qTxvd2S2JvQaGlkgypYDbzw8/1
         59eg==
X-Gm-Message-State: AB4q+uGQ91nLAsvN+Gd2L+m/1GczHxrm0FJc5gB8DsBjSfLsXexGd2bm
	lrTQplbBaFzp/ptln5NBDEJlhu+FiuZj+a61DPhV4e9eGlD2wUEBOj+zWOLK4S0Bog5KrKtTmp3
	dvr2ILyzTYErKaPm+OWqH3cyro9Bx5acqf7CPGbkgvZjzT7+u6+U35tUUizG1pOlhqqk=
X-Gm-Gg: AZFdTZe48yi/v1zmMlJsQBcGhwa9Qs/r+d4yjGpn94tFbEQjDS1kA4FmBzWEeOZC2kD
	DQHF+W5k+UcH0n37NrMz3Ogd0qCz9DBLriIUD9CtF972Zzo+7AUpHI0KfipCDBiBbLSb6tT1rCX
	/bPGNcYj+6VhO0zPzCZvjbBwKRiutjXxuB5ESKI8wBezeTwaw9GAZA7MJ9xo/XOI59+wGgoKbOi
	Z1NPRQdenD4WrYEJ60A4Vr5DN4KLWw0Ze5JGBDbUR+3bLNsL6i3yW7OPFS+mYxTp0He8cGpOB5r
	189GnsFYCDVXHfzZ7srlZ8rBZ9dsjWD9Bbt9W7/RfjYrkYznYxPRRQDYw/UCOhZxD6AB35sprNe
	03/3lmi7mRRelv/Qp+WcnD6tdW4a2nULdTRhZg2rAE0Q8oF3PL6/yHNdwj1RYiKUarccA8lxI7p
	C3+ziI0t4adUVY1Eitsg==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680936a91.61.1798874300733;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=bcf+w+PB c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX4Bn9Arr22+4t
 9W4Wr7Trl7jtYHcWLGcgqTb8BPaVh7GPxGmd+WmzaOtMs7enScwkf7ladMPiupqJq28xr7LodXc
 7EE09xApsrTpS4cVU2+kQaFKzOKfebQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXyk9aH4JsSnrT
 l5RSdzWv0hPZwzcuaugwFomdhPL4Xo6wNFI3MitqLcNU0D7ljJQO1Ufa9Sl7irF0IgBX9dTRX2b
 aaM25DzslFI0oOrQq147lv8LS/Hl/dtIiU9Y5GuOjrbkUBU7igXBcgQVIbEsZVJCtm2vM48G0zB
 E0LZYcWlOdlFo/LN6fe00hbWo5nOZulUnQB6zYiAHwklMqvB7LCfpjVDtOcE38hVXk2NYl4qQGl
 M/leNUNGihCmv76p4/wiGUvmip9IPcCVX+TsSyZoccCoqbjnd318U84+zrCoZQRT3euGqBIPceQ
 VvmfGdZCdH8CHPS95xnn8G5mYVjlXztuBECZ4AL/lH1LEYXQcEQ47RDNB4UC0gSOjnB2Hj9imKx
 KoOkGXTun5+F9O8/wvXeISvQ9CUzYNNGIAhDjpuoApaO8C6q0VD6ttvVcGNx7rdcSqMjXnp+aVU
 u2S5Vi2ND/e8S+UDm+A==
X-Proofpoint-GUID: B4oTKpjz3dzx7sQzd2gGhYWoHnyB81E5
X-Proofpoint-ORIG-GUID: B4oTKpjz3dzx7sQzd2gGhYWoHnyB81E5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1

