Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874329;
	b=abwFF1/SbZ79HmjHVuDqatfbO5sclliknMQ+UjBeHCH5f3ovsxqFUy/cmku1m0lVsdrp
	 H3RfKYEmiI3kf5qHHwO5NOTgDkThQtd0rWEzNYW6vpkTJ74s2tWx5s7fxRZogI8qdV74D
	 LavNUlaKK5g+xmhecDA28jFvG87a0ssIkhZVH5e5WNeCS5l38qylIa6d3P+LrhCX/x4Ok
	 GR2jpXJXem1ACFawhsL1hnlB/jlVP/AHY+UE4QUrA7wrYFSlmcFPK9E1TV5JEJLChWum+
	 4CKJ8hBepaUrrVw/AyfZr53dZaT65YlYMD/Cpw4VV9jrmuM+9jZCbIhbHrrFlPVp4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
	b=J+P5pG/uJU9eWf/lYOFJLtakfwahDtGD62YSXwqs17sZBPmrLV4Nefyhw2d5fyja+V4G
	 Udw8ct/aEr5tZdwF1qBDHh592Wr2foCMvJ6rfyAg16fIGEH5bn1o8/4cVrv3K+C63OiFX
	 QfLNYzgvRdysu/+kUR7HvJI2c0Q8prmsOlS1fEu47r3wK35ecbzU3ZE/BzlBVjl2s79Hd
	 n9YTCdvu//wnvZNTybQms9ZxAeUIYr552+481oxKErV4bRCa/vBTPdoEXhNNr8CuRKkUz
	 iqj0tpWF57DWYzTR4uw4NqeMYoIBZ1n9PIPJoklHXikprVYff5KK3m8HxY3Kup4fH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEkixVI6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C94A606A683
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C94A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEkixVI6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kRRR3304157
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 07:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=; b=Rm5ofsNqPLIS+TMQ
	+/4b4BpyjKmBSMBUrV2qWVWWatJmzCcFcCT5C/ttjwW/8waty1msihgRkenoUqnF
	YkfNycrBAr8h10RqcGtIZiaegudaxnVwPyTVrYfLfLbXgoM3en6SFgKyzpy0jxVP
	HBIZvGitIGcp0SYnpdBl5DtiQTOJD4Zgihh1hbZEfIwRCH5KSqlbTqo03hU6rU80
	9g8pYJKHxMnvYPt4XLXNokNuyl9NsPOqFcqZ4djBUc929ha3CxW904/VW7FUtzgU
	68WZZkAGe1m7zGNwFcEd8EBig30ieFXhBB8377GGOGUzczhHfVD8QBPnSeLXJ26E
	EYqPQw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxpknghtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 07:18:47 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so4448423b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874327; x=1799479127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=IEkixVI6hgdXZqqwIHVmjGewTcaz12OAT57x8MDPlYv76KLtjIRRJcsouoZDVwu3Md
         FhQh5OrnwtsWjsx3fM1/7wO4M7DMlBBJLz53RftkL650R4oOuQtn32cX3ivBaMJgIJTB
         2RyhFce7ZqiwFB/eWXkXExA/hAXU6FCgg6xKuMgXazrGIOGgeaMBveK8amZsMq5+ZIIT
         Gs4/vh3EGrQHaBfXOGF572+0Xpw6NkXaYpPVWjACO12FXL6pfk/tAk/rRproZ5AsxvRS
         xKCfMqWJizViJaLmwGgKkJWT/yAhfTSJdUWqIv/WSZ+JDbHkOPERDV1Aifr11RQayTCg
         5k8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874327; x=1799479127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=LqE43QyFrXnb/8HUNEIiwkIJMLvawdg+UnAr95dmOjzZnYxO/s+kEChv9byBCNjmB2
         qMDqfiC8z4jm4DmWJ5Lbj1Ri3ZOWK8LcrjFqj6P0r6HTYFPZ0zKp/tWIegLFj/TY6wha
         G5s0OAEBwVJWROfceILW2Q8wMgNZaVV/zSZ4GQdwOsVdQ1G44CMVgGP+TwiC5sEiEycF
         Dlp5wG3mw37Kr7ZouE6pjEry/KU8lKbfSw25i0DxHNOpw5jmkDJb34Vf1RWpljrXtt9K
         5PQ6wD7utJ8Vmge5zVnIShGNJxThxTTtly3o7bnNCbZod7vPeIO1U9a86x496n2xmaF/
         YUAg==
X-Gm-Message-State: AB4q+uHKAOgkQbgJ+1xHcvvG3liCpe3edfSdXsKJpJPYag2FUhFFFh/I
	hZsOx4E2hPaytgYi4uvbcQ5oxMTDi6qPXfGHwiq2MNFq++8pmN9fejwszqk0J34DJIuaP0eegJN
	2Z1vUopMqG6ZAAr18IeHfomgk6wFBSY48Sq7EpiOXwXxT47AG0VuQobr4TH/1evbLLv8=
X-Gm-Gg: AZFdTZctUAehm8ITU1b3K8NBdhEcE8QJA49F4foqw9Nq3FDOZfwl92Hr1LBCHWol3Dy
	qo7kELLY4uhTWXZYuG9htQHglG/hzuyEyR5GVmSCPi2wSEFsatRoD+8tPacrHiij8YNCETg9k6L
	Cfi+esBjuZqteS07g3rGB6MRTd43bHH5PZLGL+XjEk30pneQxyy5+9XHSbGNMKSYXkFSEQ0mTD0
	EbFY7JsBOvgDphcJe3Tn+o5oK6dJZimIu7uZ9x1jJTh0YP13/13JGarLUNqFB5MeDKcV2JxkqK3
	UExEpRU1+7LZivGtLUe61dBejBeHhyBXD7HiRmpU9onhyVQ4mAACEAmjhVtriMn88QVmf5SuUIV
	mAlJSl8gkTJIrmA2UgBCBDzOUJjvaOAArRqdKkk4AXWOkD7GFgxrTFhGRmQoq9sepRT8sIEqpUd
	58zDetCW8JPd6RNDWEvA==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555642b3a.10.1798874326591;
        Fri, 01 Jan 2027 23:18:46 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555621b3a.10.1798874325926;
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:44 +0530
Subject: [PATCH v18 4/6] reboot: extend psc_reason with power-on and reset
 causes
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
Message-Id: <20270102-pscrr-framework-v18-4-51cecce4faf5@oss.qualcomm.com>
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
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=bcf+w+PB c=1 sm=1 tr=0 ts=6b38a4d7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=Vje9-6R8i_NmrIIDdkYA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX0lLsGLrP/izM
 v5OtXdcvNkjjEpksG13BaBkU6CDYKDkwBPo0cV2nD2+UFTlJkpkncQriMc86T+tobnlM+SsI0RO
 hR7Po0oFqb9ZhFVZx1h6j8oBOdhKWQE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX4RCsegZ7hdFm
 R1BGBzbS7hKkjHAdeUCHEGHfGP9Qbtpu9zi0qrt4UCB2mydT5UnYCkv7nIzktiybrEAuyuVln6r
 Mj5kbU7b9bXJrwRI1O4X1KbFlp6476fAw1Nr6Y1jtAgpvfAe9ycw9MOpaeHbPQrKE6fITFr6F7g
 txw0jc13yyxxsQfUUdGzaZF1tu22bwCpzPm5+tX+kk8NK93/OaTd9WoF/xGIv7gWfiePzxVddKC
 KyxjwwWLV4NVA96/93msOUfC0vOfPGoe9/vJ/qhWMeQ3pTXYK7cdPlaZGuJZG6Z9Cz03QQLEqLO
 hgV+h2bAXdTfKwSxah9yo3ibdq/2XHWusEr5CzqtYsCnEmwd1zwvMg/iOSdRfzeavpcsRpu39UE
 aQhVXS3XblzfjCGcGkQEtfMUyxemTq6c68sKpf6mUSWNjY+3jnrag8IZa4tkr2cQp+UQonuU8oc
 EZnjDUQcJxcz9orNrIg==
X-Proofpoint-GUID: Bz5SYG7-bvNxVwHK8V7xWLgclR1k-R8n
X-Proofpoint-ORIG-GUID: Bz5SYG7-bvNxVwHK8V7xWLgclR1k-R8n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

psc_reason covered only the protection reasons. Extend it to mirror the
full POWER_ON_REASON_* vocabulary - power-on, watchdog, software,
external, RTC, reset button, CPU clock and crystal failures - so a
provider can report why the system last powered on, not only why it was
shut down. New values are appended to keep the existing numeric ABI.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
changes v15:
- add a static_assert() tying ARRAY_SIZE(psc_reason_descs) to
  PSCR_REASON_COUNT, so a future enum addition without a matching
  table entry fails the build instead of silently reading a hole
  (Matti Vaittinen)
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- new patch
---
 include/linux/reboot.h | 34 +++++++++++++++++++++++++++++++---
 kernel/reboot.c        | 12 ++++++++++++
 2 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index b0fac2258413..a3ca139f48c1 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -227,9 +227,28 @@ extern void orderly_reboot(void);
  *	notify value ACPI_NOTIFY_CROS_EC_PANIC on ChromeOS EC hardware); the
  *	kernel only relays that report, see cros_ec_lpc_acpi_notify().
  *
+ * @PSCR_POWER_ON: Regular cold power-on (e.g. via a PMIC power-on request).
+ *
+ * @PSCR_WATCHDOG: Reset caused by a watchdog timeout.
+ *
+ * @PSCR_SOFTWARE: Software-initiated reset or reboot.
+ *
+ * @PSCR_EXTERNAL: Reset asserted through an external pin or reset input.
+ *
+ * @PSCR_RTC: Wake-up or power-on triggered by the RTC.
+ *
+ * @PSCR_RESET_BUTTON: Reset triggered by a user reset button.
+ *
+ * @PSCR_CPU_CLK_FAIL: Reset caused by a CPU clock failure.
+ *
+ * @PSCR_XTAL_FAIL: Reset caused by a crystal oscillator failure.
+ *
  * @PSCR_REASON_COUNT: Number of defined power state change reasons. This
  *	value is useful for range checking and potential future extensions
  *	while maintaining compatibility.
+ *
+ * The reasons mirror the POWER_ON_REASON_* strings in
+ * <linux/power/power_on_reason.h>; keep the two in sync when extending.
  */
 enum psc_reason {
 	PSCR_UNKNOWN,
@@ -238,9 +257,18 @@ enum psc_reason {
 	PSCR_REGULATOR_FAILURE,
 	PSCR_OVER_TEMPERATURE,
 	PSCR_EC_PANIC,
-
-	/* Number of reasons */
-	PSCR_REASON_COUNT,
+	/* Append new reasons here; the numeric order is ABI. */
+	PSCR_POWER_ON,
+	PSCR_WATCHDOG,
+	PSCR_SOFTWARE,
+	PSCR_EXTERNAL,
+	PSCR_RTC,
+	PSCR_RESET_BUTTON,
+	PSCR_CPU_CLK_FAIL,
+	PSCR_XTAL_FAIL,
+
+	/* Number of reasons. Must remain the last member. */
+	PSCR_REASON_COUNT
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
diff --git a/kernel/reboot.c b/kernel/reboot.c
index b93da3ebe96f..5cda915a28c9 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -7,7 +7,9 @@
 
 #define pr_fmt(fmt)	"reboot: " fmt
 
+#include <linux/array_size.h>
 #include <linux/atomic.h>
+#include <linux/build_bug.h>
 #include <linux/console.h>
 #include <linux/ctype.h>
 #include <linux/export.h>
@@ -1117,7 +1119,17 @@ static const struct psc_reason_desc psc_reason_descs[] = {
 	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
 	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
 	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
+	[PSCR_POWER_ON]		 = { "power-on",	  POWER_ON_REASON_REGULAR },
+	[PSCR_WATCHDOG]		 = { "watchdog",	  POWER_ON_REASON_WATCHDOG },
+	[PSCR_SOFTWARE]		 = { "software",	  POWER_ON_REASON_SOFTWARE },
+	[PSCR_EXTERNAL]		 = { "external",	  POWER_ON_REASON_EXTERNAL },
+	[PSCR_RTC]		 = { "rtc",		  POWER_ON_REASON_RTC },
+	[PSCR_RESET_BUTTON]	 = { "reset-button",	  POWER_ON_REASON_RST_BTN },
+	[PSCR_CPU_CLK_FAIL]	 = { "cpu-clock-failure", POWER_ON_REASON_CPU_CLK_FAIL },
+	[PSCR_XTAL_FAIL]	 = { "crystal-failure",	  POWER_ON_REASON_XTAL_FAIL },
 };
+static_assert(ARRAY_SIZE(psc_reason_descs) == PSCR_REASON_COUNT,
+	      "psc_reason_descs[] must have an entry for every psc_reason");
 
 /**
  * psc_reason_to_str - Human-readable label for a power state change reason.

-- 
2.34.1

