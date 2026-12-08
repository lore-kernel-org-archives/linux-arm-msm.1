Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728105;
	b=Z1XeKoJ+J2qs649UkSsGGB1jtSy6etMUwQ89yiK6miYm0jR5whBtnpPm5K3ihYcb9GEu
	 MvYj3uuRYgQJcbK4W2GdF9oQCK948KCXGkiLurQ5Cy76Cb4IQscho4W9F7dwiPbjKEoW0
	 jVgbN0lLWj755NfcYN5MGmo0jxLKg2KWzMfTQ+MCwkSfyteTNHOzJ5VlCs78PS0w/VmYV
	 QRg39OLz97rGuAXS0dnWLbCymb+rMXzltvtazrX5Oyt0Ce4XPnhOvTUVAjv5+wWm6ufzO
	 KJ5FXDpQDrDso3pw/iYFdM0ZFnqMELuJldG5U0raZOLT8fDu2/aMgXzNyVSCAjh/c9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
	b=btb80hrarse/C7Eh9OusNW/0Jg6zj4XDwc2ufH3as7bnh1I8TDZq5zCn2ruC1ME/HxJR
	 U6brJrUTTvIpzQDyTsdrMHqtXjLtxBcRiZgkH0YzWRAS0Gn25zWi+TC/Wj5LR0IVKx7nJ
	 euKF0OU4aDVgCPqk+xU7QSugHm24alS9NzUqv4KzQEw9QSKXoKgAr2ninm+RrMeDIy+6h
	 amScAUsdmuS5yM92Omvki4VhCMtfw091kXKP659n6VNtrhPL0tV1+9v6WCuO16VF6Y9MM
	 /E9Y1jspHy5eqvB516Lm2PjRqUBfs/I8GLg9H3+7pioNdrQGHw+CCTQ8k2OOnhx48Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaU5sbQx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD5dCJMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CEA606A681
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CEA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaU5sbQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD5dCJMd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8ApSIQ4098541
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=; b=CaU5sbQxPDbtu1cH
	2PjwOblDgRz/iYPfGS8YMq2GMXmCqc4Qtagf1G2d/VDTD3v6p1BgXm6dbKZXCiag
	TnSygtZ/G/g5EaR6gKccAPsOZZZfnB+V4AgYAFTtyN/zFo5mUHvQzfJEp+jCO7WX
	9RllAvqtEK9sAdpjFBeUfoe9V72TdqqplZIZkXyI2iEbi4Iugm/Q/F07nqDgWOV3
	fbELhh9qGLkyKkIPsHAVAlWJL2NjJGuw+FFW0Q1lsslB4pK0+B2/g3D1X6Tio3sL
	Suc2yDDMGI0of3HSOpN5sgQOLn6VeQBW6N9LIAJZy4CQ8Hgy/AwvtzndsRs7s88c
	9S9O+g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjmcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:08:24 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso131351585a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728103; x=1797332903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
        b=KD5dCJMdxAuitj8c348oWcKGGua7kQI/a+OTaK/wyPvQbmrOCGhy5T7418wxyAtMkZ
         KjUwqaAe8OHvVqqu05ckFGycCrbdYg4HTirDbJta+Hl+paoL5jG8s2lf0Rr+rRl0xiQO
         QVu5bsN7/g2E14BWRtywuIq961R3rKqq99djiOCTKPSPP17ABxj1BGyY55Vi99t2wsvy
         L5BckcclgUTAq7EZ3kVD9jAFNeamGQ+uEUhhvr0fm1igjO4Bwa/1+FZBIAG0dhePXZ1p
         huYssdz9fEDD7EdxY5/vj12vXbSJwlIF5krg3djXAbOzbNQCxWulBrgTviPbRZ+Ih6G0
         mFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728103; x=1797332903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
        b=iLBaN6fvKvWtl2gfqpEKdzE7KRT2WKRUtWc5GsdEUw+ku6mw+YdDa/7PP9U9IecOIS
         HA45kfr71im5WPGSF95ji9lAis2qClsjUZbRa3fvpCAofz7yzhdsT2cfhUANTU1UeaxK
         APUbmiZCTq4HJMWCuwt2cuvqiCIEOlrgMTDTgIKGzMLFbwVXSlcdOOG5lxVEsaWi0wZU
         VY2R71UISYdDO86mFyC0WAzGYp6y2BYQchmMVcTDO7ducOsATK05mSsGs4teLyiUOylG
         j3Yh90A8gYwy/CZcAUeRd6YcsCKQJc6xPL1KjNSdw3kdLd/46Rzrp85okSevPD8j3/K5
         7O2Q==
X-Gm-Message-State: APuU4Z/6XxPT6QhnoxjDTKDJxO1+p5uC5B+on9cIPNwR4hfoeWoVAZCz
	x1GKc+EqctaxO2aURLGkUIFt9RKmkHnL/tTV30LmuTQMUev5Ska+nQilVoGctea45EHUj02kE1n
	9f8GwTBdxzrgx5TTJ7bB2WNkhKa3tAFA/AleGSPzP9KsO8ZBspHsNPNKwD0TIo876nL9v
X-Gm-Gg: AZFdTZeFIKLoZbGfU2sTCMQTiDmISQ3vBo10wGsApIdEqiwOAU8OiiwLUJOatTZLxdS
	ikQYQ6o4lhHV3CKz1uR9AHlsw1mlHv6Jjc6eAgpbeLuMQgWV4QeqkmQRS16gROCh0vNhz8b2ewW
	Jl4yI3vSylcl3PZNUv5t1Z2EIrfje7odHswR4TCT9vXX55i0Rl2b/fGwKAcNpNDa33wRXrxCDLh
	sVL7gptLhoMOgMzjinTG4Iw0h/uUf/wgxh+OjcJLyTkBPPBUe5qkk5s6hXAtTHsFL8rO0I2XXoR
	nB+Wwkg0NYmIjse6XiCJMxw5UFQ7nx95Yx0iKwnCg9+x/mCHCTfZ3b3EU4Vi7/zuh5fbgDHIzZa
	X09+L5stR01Ba+olNp84Wt2pAl3cuVfA8owXCW7z1J3MmAGNM3fgd3n4Omx7tc/8f7XFPDdcibF
	s1NpT/bjiiFw97afufQo0BZEz5Fv2xyaekNbLJ
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr2055986585a.49.1796728103199;
        Tue, 08 Dec 2026 03:08:23 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr2055982985a.49.1796728102733;
        Tue, 08 Dec 2026 03:08:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:22 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:55 +0800
Subject: [PATCH v10 31/31] drm/msm/dp: don't forward PLL_UNLOCK_DET to the
 AUX interrupt handler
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
Message-Id: <20261208-msm-dp-mst-v10-31-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2394;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=aWzyECg0qHT8tjW9mzR9b0yotRLh4bn8rwWh/jCQXTE=;
 b=nKrYQDVZzSLBaJT340wd8pzYVebObfjHQ5yAAkhGva1Eb6nXZgvqRFbRkzEtrWWFmBLsaqXI+
 aNBAIYW2z5PBjVhIRPjnGjaDGrZbT/DCJLHHsac4Ce9EokM4ZupZjY3
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: t8IypLFipI0KxGQAyknpG4VpnkHH8oQD
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e528 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=M8gZ17ILSS2YGlsJmqwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX70d21BHjzz5L
 7GQoqXv4eriw08VZlaIoXikzUNHOjlucH4wLI+1PWRZ7vaO3ypBu4PidMeE+sxvs4RZpEpJDjmG
 jQh6xM8DUyIvl/QRvB/DQH0DWsc54NI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8QL60yOlMzw8
 bWcuZVeuCLdR7P1/wt0fVSKcHEe4ZhBxNNXxP7WXgJvNGk+bpe/DwrbxnWxXcGnNlqz+Ga+uphc
 r518dK0vwpxyv7bt1c1MMj8ats+94Y+TlcL15HdJ6GdGGstEsPsBEJDlG53ztFWk4drq8b9H9UB
 d6IP8mjXolzNHkuGGPBtabFgoMC5UA8C6JrChuNxU6nMuasmimVVJWeRCIrPLmW55pOAwx9GkmP
 dL0LGnYc7QtrrPQrbav5Oiv1I71+W4BeEqlRYmzoIg/px6Z9k5+nZburccMtxiG8di10oANI2ea
 MEtuVMv+AjfFv1rfdAL1xJlAlCQKUNzFzL1PKshXJSjtPYlgVFbPPL8OFYsINv1+QMV/O2c2Wgb
 yKEpELiw2Ax0ORI6HpLBp+7iuIq1JvL/SX8/Gaf1uu4fiZC8KvNpP+jbeCF3RGIOFqIKK48Kovw
 67o7nyuH7P3bA57jNgw==
X-Proofpoint-ORIG-GUID: t8IypLFipI0KxGQAyknpG4VpnkHH8oQD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

DP_INTERRUPT_STATUS is the "DP AUX/PLL related interrupt status"
register: besides the AUX/I2C completion and error sources it also
carries PLL_UNLOCK_DET_INT (bit 24), which the register description
defines as "PLL in DP PHY has unlocked", i.e. the PHY PLL that sources
the link clock. It is not an AUX transfer event.

The driver enables all sources in this register, but msm_dp_ctrl_isr()
hands the whole status word to msm_dp_aux_isr(). The AUX handler has
no case for the PLL bit, so when no transfer is in flight it reports:

  [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000
  when not busy

This is the error already noted in commit b20566cdef05 ("drm/msm/dp:
Clean up handling of DP AUX interrupts"), which was left in place in
the hope that someone would track down where it comes from. It is
raised whenever the PHY is re-initialised while the link is down
(e.g. msm_dp_ctrl_reinit_phy() after msm_dp_ctrl_off_link()): the PLL
is not programmed at that point, so the lock detector reports an
unlock shortly after phy_init(). That is expected and harmless.

Handle PLL_UNLOCK_DET in the controller, which owns the PHY and link
clocks, and pass only the remaining AUX bits to msm_dp_aux_isr(). An
unlock while the link clocks are running does indicate a real link
clock problem, so warn (rate limited) in that case and only emit a
debug message when the link is off.

Fixes: b20566cdef05 ("drm/msm/dp: Clean up handling of DP AUX interrupts")
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 1989000592e1..30d3ed89fa0b 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3049,6 +3049,18 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	/* DP aux isr */
 	isr = msm_dp_ctrl_get_aux_interrupt(ctrl);
+
+	if (isr & DP_INTR_PLL_UNLOCKED) {
+		if (ctrl->link_clks_on)
+			dev_warn_ratelimited(ctrl->dev,
+					     "DP PHY PLL unlocked while link is active\n");
+		else
+			drm_dbg_dp(ctrl->drm_dev, "DP PHY PLL unlocked, link off\n");
+
+		isr &= ~DP_INTR_PLL_UNLOCKED;
+		ret = IRQ_HANDLED;
+	}
+
 	if (isr)
 		ret |= msm_dp_aux_isr(ctrl->aux, isr);
 

-- 
2.43.0

