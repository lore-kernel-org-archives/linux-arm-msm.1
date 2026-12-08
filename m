Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728095;
	b=DiIcob6wSwQHwAeIOB/CN4ecLuLN+d7I68HhNd+PPLPEFWsYZdj/JOj5yyrY1oFg1lIQ
	 1ljnQl1blooLG+nDkGFiaRPGujX0C5+RBH1Nxf3SsI7JVdT/cwj+hXnk27yxV0dYeLgd2
	 gZaeiQsZ2SVbBRMOP6N3ugX0oVK09wV++UzPdu4XCbieQ52m3W45JDiI+brqaN1e4/J5G
	 SomNjM+8PGRmiMoZuiGBqfC0wXx9k04X9t2IC6FflwcB0wcNOcbTrbm+RDNxZYsCdFhNY
	 8r1902DXzqjc/qEXo1GEgl4iMRPz3WrYv6pn5NOSmXvqcc4fzYVgH6fHAYGwi7XEKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
	b=rdlEfFoy2jFhs1WYDNZY3S7Lj8p0nm5bDxsEAO2BUsjEilqhCwW/zpkt0ATlisLP49dL
	 7xI3MnPpBrvJcSFvh1mjDatBiVEC57uF+27QKm1isO6J3N+Qh6/6fLTgexSGPpuyA9egZ
	 M/Z1F4+KnHlNu+VfKzgA12UrJTCy3vNCx9wCig9bvCOGbb4Iw4R/OWw3wG32TFE/5hCnw
	 Vd2i/3+CMDeZ1FEwiFZ8mK+uaI0iRRp5ueGUJUWcbRcECcdUC67Vx0TQDqEcfEXJ6ymev
	 mHBmFFpk0tBj33R3qOG867A9jKE8l2qFvSPYE5CJbPm4GfARg3+A+zp1/MBeiJJV9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHSghE+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DJgtEW4K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55115606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55115606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHSghE+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DJgtEW4K
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gm8k136195
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=; b=nHSghE+dJ1eXtn9x
	6OW9Wa6lwgZbdX9AfJ6X0FzMRgSczqTG7dzuBIY9oh45Iv9TfKuXwxvhFZ+ck7xR
	sHwQFpqkSuVftOGHLV0fRPYSZfFiNfOdIKq5RmFErNAjoM2jBANxA9bYP/lv6iFD
	CuUZWcKhwzzOpbsI3GHBtKKVTY/CffmD0yWSOhg7/yRUYI1/1jba43yUYkDLIVzA
	cdsGH1/KmLhy/8RnP5xvPjGZfdgTEZcksyrzGjXCJjoDdHCtEcqAMKOJJbZ/4rOz
	3NCByyg0qqNgnIph4HXO0GEGyugpUCrq5n8nW0hs6K5rLB6hoILnt8F6YwKIIxMH
	9PBB+Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890kcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so792429885a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728094; x=1797332894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
        b=DJgtEW4KikDXgPv3XQsf4Z+T3XYvizW+Bxia/hZldkwRQad/PtQQqDTnsS9VwZXLQk
         Y+Pv9dZ/7+YwPXqtvOjt3f5+rIMDDk0dPgdGW65tOKs29hjKVJs1p3wHpzRbYcSU8q3J
         wfE8QgFl6gFYYwTDQfckLqsATQ9ZptHC9cw1wokeRdmGT/xDpHnSPw6bPXmH5ZHc2PVg
         QG11MFaBuYRaP3lLqxa00qxh7nJfNyS0oGnFSp78ZeADE884uuVnYtb5pUUKRIR5oiMm
         p4GrZfDvb7o9HenPGjKSuQBnjD9jlIG2JNUgLmyNHHv43SsLmLgdgnzcbHrciuL2Ualx
         jN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728094; x=1797332894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
        b=Dbu32Yf8qYFohasgJcxm17OmFHi9XxfLkMysOfyNhQA9ZZTmxJhSBht0wty7bEX6qT
         DHQCFw1mtsGBaQ9d0kn7RbwQlzz1ZuySvCOvTMOD6w8YlysxB0eWiqWb+pL8GauC3zHB
         A4xpP53b3NNxuHvq8kmNptsGLCLJQTDdRrR/tH6P5yZUhsHVOTrdGEez1/9oAd1dbjbs
         kSgQDa9cY7t6LVCpXNClH5cpxE3hotkXlQR/lkCJ7sff4igQkk35pty58xoCM31BKn0l
         P+O06SSLehyZcObJdAg8ZAJnFsEQjmzwM6pZVwqmfeBSv0CF7izZmD627Vls8xXFw205
         q4Yg==
X-Gm-Message-State: APuU4Z8dPNsRfSQfpJIPgXaJuPzJfegRI/2IDEIPlzBRJ+aCE5I2W0SZ
	7Bb8O5lwFCD0rlF0g49FjAaWY7P4/Aad8vZuqttTjyDTXHNJM72VD7tAqZWBUnUT+N2HxjtDt8r
	FF+MZv2kTRxoGH7t2fsXeNrenbLWQJqy6z80EvmqxeMihU75iHPCl0V84yPAbdxWmtTPj
X-Gm-Gg: AZFdTZfViIwIY1wVcuIWMhi+6gpp/T9RjUAKQJ0jgcjObdvZuMXoCZo+qpHPed5qtB6
	YVzdd/TkW3mtm2N+50tnXUIvmNJL0ME5SUphyivgXbpvHesi3moM+wVIt+21bQiaJOu4Urvupy4
	9m0A9QKkVP6w6DiKlaIS+Syt/lT1IN1K6OKn2XLAFWVZL2hotJiEOeb8BOaYHaeBzQ+CTXhZmqO
	Bon+zGHMmj81F1lxVcyWaXoX6/Iqa0Im0hWfparsBVkw6HbR0S3rZl8r+F+H3s/1AjyU23PVr2N
	FTKf9xHyvpFklXllWklZWoLTVSq46rnhjMMvEYR5HXTUIc9bALOP7k5tfFV0nhgEy+yk6EvVNhK
	FizxCUw9vFs5ycSURzvG1F/4mub+SyY7LsyZTi3YKhMMb4oGwoW/dFDMHfZ3lMC5kFOd9cshhfy
	W8wSHAs/fraX9PzV+PZj3c+Y92B6ajGdskQU2V
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94a827e2baemr1976218285a.18.1796728093465;
        Tue, 08 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94a827e2baemr1976215185a.18.1796728092996;
        Tue, 08 Dec 2026 03:08:12 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:12 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:53 +0800
Subject: [PATCH v10 29/31] soc: qcom: pmic-glink-altmode: skip retimer
 reset on DP IRQ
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
Message-Id: <20261208-msm-dp-mst-v10-29-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4168;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=p9+WRhbFHw/v0eEcytejM8N3gm8n+YzQpDU8OGtAz+c=;
 b=YqFWCaDq4ZvwBYWHWigK4Lg87UwM7VvTDIn7C8/lkOkfqgEkrRa3SC7IZfrQm5EoSBodMXqMT
 DUXYAB+VjyFAOYhHSLV9wtXAogqu3LxUxhGONvBR1BD/2P2xcuP9cR0
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: VCXq5yrdPIIhgzzMmQHt9Ec9-_hJlF9V
X-Proofpoint-ORIG-GUID: VCXq5yrdPIIhgzzMmQHt9Ec9-_hJlF9V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwQH162i6OZRS
 9nXkqVl804lfumAnj+3UZEvBiLm5/tenRVlhSmWTXDP7i+BpTON1QnmgqNLLtpJxd/82CJXHjno
 EjtDI63OpXYHcikvvJAw/MM6Sk4l7sokL05aAyN17lUIyroq89RbqYl0qu3pdmG1hUDT8ZlEbgK
 arEDCaMnQCXXqwsrfRuyAXZzOp4yav8Y7F63do/E39DSvMvl3Ulw31FiCdwinyEangC/T/1wNt2
 wEsIfsxaMe+eZnxubTiAfVk8mllupDSjV46WZlpc5qr76+ayuTWarF7YMo1EuMpzk1qlyzFsNbM
 3BzdHKe5oHHpXqWAUn8iX9W8JG4mtIdsk1USQS8VBFz08PN8jC+vZyzdB93N9NIlhNmmvmN+jii
 A615ZZzh/kiW82wlwYDVAOQY1idI8NI/25i5wjC9DGyoQO2/J8RkaNvyWa1XX7ekEUNJTfbLfTN
 lX9RqX20/Na+WlL495Q==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e51e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rzLW7fUJNTnmvIt_Je4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxadnkTpPZj+L
 PHztbJpG+SGoKCIZdzPZnd5SufFNCNW3c1BNV7FDYm8RKdpqwomn2FJQBMXm8BtwGf6O/pjYi7S
 sbadBhWinJX9qg/KhZg7+qMEnLAFLTk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

A DP HPD IRQ reports a sink-side event and does not imply a Type-C
routing change. Reprogramming the retimer for every IRQ can reset or
disturb its datapath while link training or video transmission is in
progress, causing intermittent DisplayPort link failures.

Cache the successfully programmed DP retimer mode, HPD level, and
orientation. When an IRQ arrives with the same state, leave the retimer
untouched while continuing to notify DRM so MST sink IRQ handling is
preserved. Invalidate the cache on non-DP modes and after a failed retimer
update so later DP transitions are always configured.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_altmode.c | 38 ++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index fa7ff8b929e3..383fa4d49371 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -121,6 +121,12 @@ struct pmic_glink_altmode_port {
 	u8 hpd_state;
 	u8 hpd_irq;
 	u8 mux_ctrl;
+
+	/* Last DP state successfully programmed into the retimer. */
+	bool retimer_dp_valid;
+	u8 retimer_dp_mode;
+	bool retimer_dp_hpd_state;
+	enum typec_orientation retimer_dp_orientation;
 };
 
 #define work_to_altmode(w) container_of((w), struct pmic_glink_altmode, enable_work)
@@ -180,6 +186,7 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 					 bool hpd_irq)
 {
 	struct typec_displayport_data dp_data = {};
+	bool retimer_state_unchanged;
 	int ret;
 
 	dp_data.status = DP_STATUS_ENABLED;
@@ -200,10 +207,31 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 	port->retimer_state.alt = &port->dp_alt;
 	port->retimer_state.data = &dp_data;
 	port->retimer_state.mode = TYPEC_MODAL_STATE(mode);
+	retimer_state_unchanged = port->retimer_dp_valid &&
+		port->retimer_dp_mode == mode &&
+		port->retimer_dp_hpd_state == hpd_state &&
+		port->retimer_dp_orientation == port->orientation;
+
+	/*
+	 * An HPD IRQ is a sink-side DP interrupt, not a Type-C routing change.
+	 * Avoid rewriting an already configured retimer while DP link training or
+	 * video transmission is in progress. The DRM HPD IRQ notification below
+	 * is deliberately still delivered.
+	 */
+	if (hpd_irq && retimer_state_unchanged)
+		return;
 
 	ret = typec_retimer_set(port->typec_retimer, &port->retimer_state);
-	if (ret)
+	if (ret) {
+		/* A failed write may have left the retimer only partly configured. */
+		port->retimer_dp_valid = false;
 		dev_err(altmode->dev, "failed to setup retimer to DP: %d\n", ret);
+	} else {
+		port->retimer_dp_valid = true;
+		port->retimer_dp_mode = mode;
+		port->retimer_dp_hpd_state = hpd_state;
+		port->retimer_dp_orientation = port->orientation;
+	}
 }
 
 static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
@@ -214,6 +242,8 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 	u32 cable_speed;
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	/* Device Discover Mode VDO */
 	tbt_data.device_mode = TBT_MODE;
 	tbt_data.device_mode |= TBT_SET_ADAPTER(TBT_ADAPTER_TBT3);
@@ -271,6 +301,8 @@ static void pmic_glink_altmode_enable_usb4(struct pmic_glink_altmode *altmode,
 	struct enter_usb_data data = {};
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	data.eudo = FIELD_PREP(EUDO_USB_MODE_MASK, EUDO_USB_MODE_USB4);
 
 	if (tbt->usb_speed == 0) {
@@ -307,6 +339,8 @@ static void pmic_glink_altmode_enable_usb(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_USB;
@@ -329,6 +363,8 @@ static void pmic_glink_altmode_safe(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_SAFE;

-- 
2.43.0

