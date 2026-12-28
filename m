Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465907;
	b=uieMad/ztLqY3Oc3KhyJ495rn5j3ht30pE2FPCWYq/A9ieMdanSrrtDOAQTiZ9zDSA6g
	 G/lKCyJOmasJWaGChoEd4R2/OtkiMDgY/2kr46A3v0tktzDiwBIh7/yVd88SjlNKJwnwk
	 eMlUhKrv7ZNfLGwmNoIKOxUbKRnsG2LtuTwPtuIH5m0JTodE6ch11wIwfMWVZEtuZsV/X
	 M5/kOJ/2jAzRUnbF5Lo17TcHir6guKObAl3vOd1rqOgmLaNDax4x5OH4JgFiErEFFX6G3
	 tsT2mBBQvE7cWMSHSYil84LOcTZdJ1KRhRkYVwjo0uu9Ag3LFyi0ZUVNb0ZsWVhS3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
	b=TYsfH0twc5JTuroyLIf4gUayAjC+B5gNsaQV2r5FhOmNW+7lJdGbTVADMaFpTsDJT6dr
	 tvrKfU9a5ocO2M5U6I9Tbiz7qN2/CNddlNZfgi0u5R749DnVKQNurNGI3cMCpMSqo0CrW
	 G7+BRMixsYV981NkcFfmrLZ3AQEM0pAKa8itlcPcF1FMjC5Rxe07eNaB7Y75iRaaoH1p1
	 gybCcMOBHZ/trhwt0wMzVwbZn5qJ6B0GBarJZXAhauQqEV/INGO1T+8Whez4UDr+GVBQI
	 M4/XCJRWArDODkkpqH3ke8XDHZSlaJleKq7g+Ib1lFtK/NXKSt4vQEN5aTxuvtHDHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03353606A69B
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03353606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpxhr3148938
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VZQWsayO7f5
	ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=; b=GvvpLzBRhCxecIKFVeCetRJAraQ
	P5WZ6ltbLmngKwdYg1vxJsfyVqbemlxjJrW9xX8A5PfgOdBCooltopkA+vF4OsFf
	cjU/DdzZg9vzbxFZA0PIp8mz3NbbtuEXxLkFP9hP+14013GkrVCQJE37tiP+N3bu
	arpbryCIQkhV26quyOwGFF5GzFHgzcsaEeBLQq8LWGqRdrYnmI/PmCpnqaqXqA+n
	nuLpw4UeGDvaoOPoA9CMrnjt6JjBtE1D3dblxOtBZVSPTZ5kOZAHikIChgvfdQw1
	MPUrQ3JrQVS2oEoKwBp1gVKyKnVjc301RXdKXy9BWZ4CPWbJLHldJKsXuEg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0wc4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4820526a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465906; x=1799070706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=W2qZ+0B6qsUcaSMDipMLbq+fvn0BbxfVHQjFmVWaMvlAwK1Ll6qz9Ia5v3YmEneQmY
         ePXPiu+qwh+VNsKblqmt4Vn0FvtL7VbEVxBV1XTbjpuVjhpS3ZffHw6FrEmFjO00OQ6i
         yNjwmajJ9/4WJWbkxWduowZ00VglgghhbGAxA65S02dLfDaHoBFG6Cies10cvYL6fMmN
         wTXCS49pGfGtjZyx98okjpYrybUoc/Zi7w6bDsnfl+AHLs1szauuqX7o8Z6iDIfacLZ1
         okDOXO9PtTLZPcaxxN1SZXIWKYsUSohZoF3JI6hV2S5NOzSBczBWhAWmGhS/O2v3CkYL
         2+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465906; x=1799070706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=SsedJvSfuLGcSTkUqv4TORPXFyV6iN36dhI4t8MR/FWElfK3AoaYXuk1MRg6djkNMP
         vFXyoXDf7D42vsI2+xPl96Zo1vnt6W+1o93hCFNLHC5DEOS38IoFe8xdF0OoLh4ppLWT
         eiEqbXJ5baz6Gnk4WfGmrXoCdFNNYz6AKFoP66SSxqw/Ukli5d7ZB5h+lokY1lhph5Za
         dpPtwKfDSv+PK0ysyL51lLQPkQoh6FfNMwAmL61Zy8bvb43zgMeqpXTVbEhd57D4/6lg
         SeftwOkgUSlnkr4ySqvu7h8l2naf5SOxG3MJXx9KwmOEZHo/KFhf1n1uh+CW6Sl0uZw3
         BO7Q==
X-Forwarded-Encrypted: i=1; AL+hErFb6U5zx/jIia6OQCoVhGL3oFghpGIv24eOt228M6zTHFUOmKnWFkX2DDxanHqpXc7XcqtvDGuVn4ix4CTd@vger.kernel.org
X-Gm-Message-State: AB4q+uHov9aHcflMjNmmXIgec3XmxiBjV+zfDNMJShZOnAjy3cg6wNER
	SGJxllOalDKnpzOHPdbqZHTfH+nlc1+rU2M5jZxXCpVl9qwO9zQz14kHkcOIbfqWCC7ZXKhcfPg
	7Rh03ABQjSwv3aQiEVCpApw8RAh4qSRH8Qm7n9OsDhaYQG9Z1Ob9KUKDSqZweBJgjGWN+
X-Gm-Gg: AZFdTZeA2V92uaU8jdIqtpUOrBBub5iXkS5mKWjT0iRiE/AtJ0Cq+KP6kQ8/RybiUo9
	+KD3Ta4M6H8S0lWnfHg+W/76AtU/E9+Oi0ldlNYB7xsqNRxwZkP52ZwgGOEYMfw4B5Wz7qSuWte
	mVHsD5mg8dcaLNS5ERqza/KrKrikQfqs+CR37Sbz5M5KlCQemAhkfRkSp8U0Gz6Jfa4u8o+tC/f
	BB8C5amZX+oDyrtBW7bVk40+l6KppWGkR04/2Z1ZK4dyiBVbHdNKXfUbgbE4v23fipyU3oNXm92
	UJ6uBCWJ4IjYI8WGyQgsdinDUxJR+ntVGc5fx28NdY9U62krqRMKEAXIzxg4C0lm2+w8iZheY8P
	NEbOh+UWNNKZVrUCDDbe6l+Bm2dSonsLTBrMM5Xdx8g5bBceTUU2BoOFSj0G4Mexzb1zlJOoWeZ
	FSvS2pEm2RL35VmuI=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118125a91.1.1798465905597;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118100a91.1.1798465905069;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Mon, 28 Dec 2026 19:21:13 +0530
Message-Id: <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b326972 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=RQiSzOUphahMK7gFWXwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX1eg1w1qNby8m
 oT8Pk6YXyz4huORcXqcGsjMraDiHXGvyo0ihb4xm5/RS9QDGH4R8aYOYZNgi2+nBxF1051zGfGr
 9f9b2e7cEcvVWejVUQD6JVwJD/XtS5bxl7CkEIdCU66DTURUCk+1gV3fjfhB82fi0ZBJkFCcdhz
 dfIno7+r9eoy2x/FuZEuiUp3SWRm8a7lKf7VY/9or3hNkIo8ck0shQ1f3y9VP2lemRxuYlRuvwS
 dyDtxrI5Q8bX6FOD4dJcQRtlFNWV7BviPpp7sjdpBMpwY2G6WCVpebHAK5gwhNGbtOsG3D+KcEj
 yufaBsxeafvwj/h2X/RWTynaDl/jSeZJj/91raCbqiNBcRnWAvYOhSBIdh+2/N6KqsEhOvzNJRJ
 KIX4NL5Jd0yAS24UvXQ9RoXYZyz0uX9PghOCzROOUuburSQWeIehLDvpxrcF0ENa3SajM4dusxl
 vxFLbwCZh6NJcXaQYRQ==
X-Proofpoint-GUID: e6sIbWPcSVzC0jMkNQ2kOiGcn4tX1gUf
X-Proofpoint-ORIG-GUID: e6sIbWPcSVzC0jMkNQ2kOiGcn4tX1gUf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX7y7g9Km/0vFH
 BSr8ERqbAfwL2JOh9gFQ7W2OIZx54eDAKXsgb+PYEgc4Hm56qa7L44oKZfDk+B4hExYpYkCQTHG
 xdq83XyJ5lBrUKwJgIFPiSPHGUNDGdo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Until the gadget is started again, the PHYs no
longer see VBUS as valid while the role is still device.

Restore the override right after the reset so that Qscratch matches the
current role again before the core is reinitialized. Do it only when
the override is wanted for device mode: the role is device, the core is
not built host-only, and either dr_mode is "peripheral" or a
usb-role-switch owns the role. In host mode, or with no role set, it
stays off. Put the condition in a helper, which a later patch also uses
at probe.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index e310d6c9a3a4..a3437d44299d 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -140,6 +140,26 @@ static void dwc3_qcom_vbus_override_enable(struct dwc3_qcom *qcom, bool enable)
 	}
 }
 
+/*
+ * Whether the VBUS valid override is to be forced on while this driver
+ * owns the role. In OTG mode only do so when a role switch owns the role.
+ * Roles set by other sources (e.g. extcon) are not tracked here, as the
+ * initial state is applied by the core without notifying this driver. Never
+ * do so when the core is built host-only.
+ */
+static bool dwc3_qcom_vbus_override_wanted(struct dwc3_qcom *qcom)
+{
+	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
+		return false;
+
+	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
+		return false;
+
+	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
+	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
+		device_property_read_bool(qcom->dev, "usb-role-switch"));
+}
+
 static int dwc3_qcom_interconnect_enable(struct dwc3_qcom *qcom)
 {
 	int ret;
@@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
@@ -717,7 +744,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_put_sync(qcom->dev);
 
 	/* Role changes are serialized by dwc->mutex in drd_work */
-	qcom->current_role = next_role;
+	WRITE_ONCE(qcom->current_role, next_role);
 }
 
 static void dwc3_qcom_run_stop_notifier(struct dwc3 *dwc, bool is_on)
-- 
2.34.1

