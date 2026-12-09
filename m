Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826127;
	b=FUfoTEkDTLD1DbLdT7O822ZrUxnhsXJI9O7537QPGl3OPJ7R/SenJlKxBMJ0mICvnShk
	 Sir2l6Z2zcvERuSTO1Neb+U860KtwjH6bgnIDMbyqPHT59XdvHnOCAIN5ySyMh5DHSubR
	 uBqG0BzraHo8WNPy5Tc94ObB+sm8LHfLAtJWYQagpalT5JrHrgAZk3A6FwInKrCNnqOUU
	 0yO/yg9Q0CTimQHOxHyEZXF9vj/7479q13BqmY7k1McSlwMyYFEY5+CQpioZLtFq7MwDA
	 8a6WczvifFo7+9E1Wa0KAKIKCTj8qpOmQePo7JytEzA81yZcRTU1o7aNyv8dcjKXulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
	b=fJK/BWkTxKEtHfdtQAd3STRjcq2kGaAa/IeqB/maYGf1uZ/8PfyEUOy85omcr1UsmMvk
	 MwLYqLCzT6m6vaKvyoERmmiDKvigjmYMEmBAYSqx4VEYeVideFr+++Vd6DzX1A75XTqYU
	 aNo41Fjcld5pvQngCpgoKiyfj5H/PMUQzd4P/mv/F/hWlqJeqpyUqKcPF2HK7IC0lCF23
	 bB5eqjBHXLG+kW3nWLUkHR09itWkchtxOrMzZKUfVAZS5nyfvWmXJTyCtrYqOopCVgfsF
	 HNAgNeCGR1ahKf1gEhBAUKswouQNvfJAHQ+pwwDHeZ6GiAcVLtgVY47FU36FjvQNxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E41C606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E41C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlfE3088605
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kW6YYG+EM5a
	hF9/BCfmefFfV2cm++xvxn4PyznfGbZY=; b=SFlebRI19jyKLc8OHi/iCnJHqok
	EyFqKcw6fUtnQ3P010IyUzAQjLduRWA2CB/1/AB6P8RaUatMQHgQxfj9quAOLGMV
	TrXp0Ig/bt3ao+7SKa5VayASmREI890p1S3Flqwvj4bfjmYatej+DBkcmz12MhDc
	jJGm8gMdLpKfuqvE7mh+eDiDQ96zCQWL3SrwpXaTJyclB4jOs4dNMVchYIklIb1Z
	BDsehCsG3m7/WIGqjrobZY8QwvYRLSOGldSDyAKbdIOsj1+d9/uowoJfD3/tIt92
	VDnGgXy2/53A9m+adixSRDREVebsQtCs6bk3MrHT5oDN3pct2nEYU/A/WXA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173sys3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so8449995ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826124; x=1797430924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=CrmQBLsxn3ZhD55eVUX8F+FTwZLpE2xbRUqhpdIZnijCQnp1E4lnZSvr09q67fb4lf
         E6wcjLtYKWHsdTKWCAjGuhDLkNtuWw9IbLNJJCmCZKGs6+rnK8U1/o/8DeJ146wSnkVb
         HZJjx7jBINXoo9zN2neoqLYq7MwToZq0IrnQ/GZ5kHiu4ZAdEkEkpyCRgifmR+ZmlDfg
         VmX14Fql58w8MAd8VWG7l/thktKrz8Wm+njhzfUMEFYiMB/T8tuiNza1ECwJxEyRK9lf
         +udq8I3IHjSMbz8o3OoCMrNKVwLmdfiLNz7T2xVwGn0GsMzxsbPRvLsnO7nVRwyyT/pk
         wkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826124; x=1797430924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=CnslfzkkowLmCl9ocBtMMtilIgDMhbuNlQda8RIUvHEE7wkgl55gV1xJlDvIkE0cjq
         zFfAYC6heLJqN7YMho/Q5bCy0A9qThC6dVUvsxrgpi+BeZmCVXjpJd24NdJ67c191cKo
         HUxkBvwDR91HfUaE1jEFpzmhdr+Ww9/0whS83zej1+wcR7xVdQihyQLYzhl6Viinww5r
         WvozcmsXN1evTBU94HkCVdAYzXNWvSS5XqvW1AdCpWHyTyY9bw5JGNJVVK4Lfw2jR7dA
         rtVK1HiS2wOqmOvWZoTxCzcyJEUT16g48Pu18bCagA3UsLZyGyj42qV1wgbZ+Yy68imf
         fgYw==
X-Forwarded-Encrypted: i=1; AL+hErFE0v4vFmNNKHdfNypYzOfZmifDvU6x5OJ8/WS1I33mh/lhFI8evBGQ5VL2IMu0Wo0s3NaFJsPladDv5BPe@vger.kernel.org
X-Gm-Message-State: AB4q+uEWcA9Efei0Ssn/lMTfQQxjUvKegm4TVSNSfulSxY6lTVZYXqYB
	7e5ZPaVAgW5UX6bhAUbNsd5HpUigwBILiDJ8a/06FeNItvDAC1hYbWQ1ZdAL2T7qu4uZhQKhKUu
	e+s8WC7eDGXsvYpBx5UptzGhUzQ1vHL8YYMR/PxXHXCPN46EKkUEDIkOoZzD+tC6EsrWp
X-Gm-Gg: AZFdTZcQubRFfT39Uge4sHEv0zUmBYEIapC+sb8cB2gvF0EeOKdseXbRCHz9tt2slJ9
	vjghTK6HTwYnE6vhFg1AWnawCj+EoQtdY1hDrqcKLag9Lc5CPusS7ra0V4sAuzGYSIqfxoprcTu
	dTb88V7VBbiDANlSk4Nxd6plPVyreUEuopW+Iq3HTT4yPOicU6G6qXEpzCY8KIVlZeGtiNBcTiZ
	GS2DQGDnE/eOH3sD9f2VcePBMsjUP6xy4F1AYkZkC8vCgocJ7kpAmdFl14V5Q45jQzKlcikvlGm
	0h54saiAM/B07LeOrhQQF+JeAQriuaF/6l02Z6bw59uXBXNa3rffXJS3s/M49EN/PSO/6zjSmI6
	PzswLLDNAHl+Yspm+QkADRohVyuV/uWxTQPUy5Z5Gbl4iC1vAPWM9OThqRFQLURJBjzgHvdi/ru
	JYiY8ShA==
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014225ad.11.1796826124313;
        Wed, 09 Dec 2026 06:22:04 -0800 (PST)
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014005ad.11.1796826123856;
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 1/7] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Wed,  9 Dec 2026 19:51:46 +0530
Message-Id: <20261209142152.3389756-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: GVArmZTAKlygEYKDDkcrOyfvXtAk3mFo
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19640d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX0aWT2/RA3kYe
 FoeZys4dFzItEoe/iNAv4ESwW9qH25vyNtuT14P7Quj2kcXUHIb/9qIFHzE23VpWYgwBm5lzKT8
 i0RwhnENWELKlrP2offfFiX3uTHGKXE=
X-Proofpoint-ORIG-GUID: GVArmZTAKlygEYKDDkcrOyfvXtAk3mFo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXxSFfZThz7ndx
 2zcJNi93YR4I3Y9VwrWGGRc2ojD0IA+ONSY3PqLoJvs/twz/2H53pFLiy7Qj0lXw6jVm+oKVzHb
 GQIAl3xo6zGSTK2xRUkJwNVvrzHbBZInpyJb3VO29NwsvBxqHRz5iq9ANOtasziuHlLs+XYEpfd
 DfrrTQ4MMbDfsYSSuNT/2FJ/g451wEIRrZSZf2iZPBV3atINoJa8mvQgFo9Jax90wMwLt8GarH6
 wMZXYTkTuRHicDYa8xs/OQh1oLdsNlJXeKA3XytlHGUAek94lmRVB2U4sICSD6u3cNRJ+eyJlvE
 z4FHan+6fgxbpYCJNH+Jayfi6zc9um4mPpWCTLMMFcsYIJvm/mxhJuaMBOn/Y94cQ0UgebZCq6t
 6EtauV2QaHZ3WhLdlBZ8+1KbQlTZIN/hefZLGBZff0GS1ODvN/I6wjetqHB4qMsf73SaoU7ktxD
 /jQKlaA9zzsyoRm9kLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced, and the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6..9caf4608bf3c 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

