Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728081;
	b=VdTLSmjakzzfzChOV+97DGVKgEOdbwQ/xC36Jfn8jlFhFT8kqdIQ4eRZJ2Jn3i0H2DBB
	 10vRbvswt7ffFSelvyuuaFYUSbNFR7frISMaHP+jWByZGjBelFAiriofW++HMRBU/Bgyi
	 MRMCPDA/CfXvWGVsE6vxhfww3Ra2Pjqvym0VaAANcLiQQ+pIDdvaR33c++m291oH/+NYz
	 fGF5wXE5PUZxy5hcbt39KkTkdHmP/xEV/Pj5nVxWYgHu0rAwxm+//ysub8IxAU4CQQ5/b
	 x0Fb5l7UpKpKM3Lc3eNpaDaYkzes+LQOSjRBJpmD+YXsRySCpJRB5XnmqagJC0gvd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
	b=ot6MsI5AHl8nfQeRshL33Ntj462kZIacPCgwOb809XbyQ2qCT2BAwyPTgClydd70lh7I
	 VmZ6HVl1NmMmKu70yaBeCNwp0/ECt1IgUxGlK6K/xgtEWOIP4fc8wuyN5/Kpsh+b4qKaX
	 MrmwHpX1FP7Y83HRonMApMky3azt/tiuMmmTTQw2jxvGXjmivFeNnJtvlHOo6DY72p4Bb
	 4hJccESdTbHw3bfFYlqUE+d/qiBbT40LHBS31I74UI5lYTeZG7iq5zmdux7DWbN72T5qL
	 Ouv+6aUkP+7mVeBgOJuNn+TkjHeN2tPr32SmB8Upe9oT46IACawp2EVPm1KiV0JHZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC3X2VC3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F831606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F831606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC3X2VC3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887Jw42872498
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=; b=mdRa1jxZKUf3F0wl
	raJ5707Sfbhg6pNcZOZoE7QA3LpKttBE1uy29ROQjVjTZ6tWNbuDGid8JK+pl+eQ
	tPEglyz+bfHKrDSgR2D4xyrRVW/wkyg8/sVeByEd/+CQscrhGTMB6CbM/M+QaiKL
	HXH0DsUTEMDjwtcgUNRXOoUzG88luwizGzaJZFsWen/5xDpGYqEpa2z460WiqxF/
	EWGA6dAoTmqyMDNptqV8wusDz2R/OU//2pSaHZ4XBBE7AyzVIB3KFhlYZt6Xhsi6
	VyM54VQ2DSosNugnuAENCmjD/mL4eeCm5SZk0SM3U6/eRqCb61zMtiUoc4lNOZLe
	jNgWHA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8mjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so495029985a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728079; x=1797332879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=hC3X2VC3ZEzhUBYAPii4WMbb93JQKNX2WIgU+2vV6kHg7NQYWtLBeUukAaaZXZ8QTL
         ssgZJzRe7uwL523vb9UFD0f2DDln2khN5Nz3R3gkd18FOc+vkq47h3nEhmxG7QvsJTEO
         ofo1gDviJ0LHhJOVRMs+LLSVJx+3G8ZkItwFql/oO8d16KHG0tDH1RpZEjJkM3qusvnk
         Q5uC2Dr62h0mbM9T2uB8ZVQMd2I05UtzjB+Lqehzl9nM7sMKJ02gLkHi8iK907jeGzDA
         Gmw2r7pthSv81EyQOdj/aEWwZll7FllxS046TddEoH4AJZ2nu+n6Sp///vONDyxUO2k/
         MGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728079; x=1797332879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=BxArLbcZvRvLGN5MyyLHuWSmIDlK5imChrfdOuUWsqrp/vVgXC3kqYwcyfNDvsQzx5
         r0lq5juMxgt1OJmpnfZimYEsBbNnnAZTJEgHHPKTo7y8gQIybO10Lh65lCwJ1DeW99zE
         7wa34rfZZJB7yxn8dzTJRhMB4OGb/2ckp3q47QjXZ4Z6QDSggWC1UF/+JAiq55CZTYA4
         5AQ4wHurrPmXQcAfagSrfoWlrg5SdHp61zqb5TNQ/8fSsRDe+I6EYd4K51dl1hqVy0J0
         C1hpewAepqMHxMDn+EKmRVZfaiPEM1R0aV/ensjS82SqHTANeaBcmS9jBG6gCs5QUX66
         Mfdw==
X-Gm-Message-State: APuU4Z9ikBzPaHj7Fw274l8pKYFfgs4ZHDQtMPzRtx3cHas+fYcLaYY7
	kI5dSj+7JuPjoQnnotzHS24XQ0xPlmRIauV6hSDI9401T0t4xgYkX55OcK7kSVLUPHinAQR8Ao6
	MLSTAWFPtRDh3q41ltriz68YhyPoMBlV6JfI66LTdoX1Jkjo/9DkT2ElPmHPwJYMDoBzmJAUhd3
	3i
X-Gm-Gg: AZFdTZf/bZsWc2ao+I/BkbxYpClzm0Juw9UVhy03niLzbp7qYyEYmz6VLA4m2SpAAi4
	goIzmKG2IjiI2iyaBLOMpSb70DTCYu1naTYv9rNl0XqwygrX8Yn/SwI9rp8hwND+Gu3v2vvmQWX
	z/MLlZSV+ANtlkgUu0C6p4K6UPoUkztOSY3in2TqLfrcC00hwrVSrD9Kmt0NqgSisjHbanbpjYY
	UBtNXtYp+hhakv9TtuT7XtQmd46m/zSzaP/hspTVBhrXwwc7WRZOlDsUjGjeej+CH646XZU1ALd
	6ZpK0BD9qWfkWqR4CaHr4Z5TKPzbF0wx7Ud/NHA2zye3sxPzUJfQVXEExll4OcdoOvNc//OThix
	k5+EIdzOxAy09nPXNJq2LhaQ4wNr5nJGWokZ3Q3ME9gbOdpXrjaXVybA0fHjbXgn65sQTJnYrhl
	DcYz+aMwc0JN4ZeqrSa73okfOtvoEqih8uKTAZ
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121566885a.71.1796728078396;
        Tue, 08 Dec 2026 03:07:58 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121560685a.71.1796728077724;
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:50 +0800
Subject: [PATCH v10 26/31] drm/msm/dp: wake threaded handler for HPD IRQs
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
Message-Id: <20261208-msm-dp-mst-v10-26-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=sLCxGoYqZb34RUEawl6jSxw21azMQB54W5uuYkrgzk4=;
 b=sUhmBRDObFvEjACoFgajG52i9BiYFyWPUXfow7gkSQQn5x3pnJgUlXxIoAIfJeetyQF12aw3K
 b64el71YE4hAtbzefB2zusByeJ9wiy7wGplJ8CpyOjJS4kBmHy+oTq5
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: 2De9TQzSxvOrrNQeuREHhbUBzOAf8vyx
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e50f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rr3H4PImTD0NAioKu5AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0WBtpT1DQRu5
 oyPB/fiegx7SavQWlg05JqJRTncHilUPNwz1HJ0YERLo2EmqjiSdrDLu9dhk3IMCaVDUGN0wbHR
 EP3B4w3njFuFSETtkVCyMbv/Eshhftw=
X-Proofpoint-GUID: 2De9TQzSxvOrrNQeuREHhbUBzOAf8vyx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX77ZFE4uTxmdv
 KS4RKlsEtiwo0wuH+Ab4T9j4QQWjo7nNR+W52JlCnQiE3ziEkOsrbOIKp2as3PQBVnfr4yUOa1M
 5hIhhJyvVroeVoLc+vS3UDkD0QkSFHeKd/jwO9vkK6m+nQEQ2wGJi2Mdbr+xG5irFsiSvBAT01V
 o/GxNDSgCzGDpuNF8Jy6MUT39H+i060Vj4bRuORNh4l2syDL1w415CbS1DO6OG8yO8WlCj2K2vo
 /v5CnvrkmtEcvos2A5gWQ6Mm+wURB/h1YoumYIlIc9PKzlKBHx4EOpZXcq8yjyCiqRRor+hKoyE
 1WjPgbYIJYkkER9o5jHo+xpxhGEjxTDT3O/YphjOkfhR1u6+OzX+cKiWkp+6Uh2Yw/+3XKlElbp
 XkM+OGxbxeW3aTySXJfVCYS86HNbh1UF2AzMTYIyQ3ie52Dsrwtwu7P1pECy9nwAxpPRmpWEroH
 5gVW0oGejcs4m/IKyPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

The primary IRQ handler latches HPD status for the threaded handler
before servicing DP controller interrupts.

When an HPD interrupt was pending, the handler set its return value to
IRQ_WAKE_THREAD and then ORed it with msm_dp_ctrl_isr()'s return value.
If the controller ISR returned IRQ_HANDLED, the primary handler returned
IRQ_HANDLED | IRQ_WAKE_THREAD instead.

The IRQ core wakes an action's thread only when its primary handler
returns IRQ_WAKE_THREAD exactly. In that case, the HPD status was latched
for the threaded handler, but the handler itself was not woken.

Return IRQ_WAKE_THREAD directly whenever an unmasked HPD interrupt is
pending, after servicing controller interrupts in hardirq context, while
retaining the existing IRQ_HANDLED fallback for non-HPD interrupts.

Also report STATUS2 interrupts as handled. msm_dp_ctrl_get_interrupt()
acknowledges every pending STATUS2 source, including sources that need no
additional action, so they must not be reported as IRQ_NONE.

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.c | 7 ++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index e301e54e86c4..1989000592e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3021,6 +3021,9 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	isr = msm_dp_ctrl_get_interrupt(ctrl);
+	/* All status2 sources are ACKed by msm_dp_ctrl_get_interrupt(). */
+	if (isr & DP_INTERRUPT_STATUS2)
+		ret = IRQ_HANDLED;
 
 	if (isr & DP_CTRL_INTR_READY_FOR_VIDEO) {
 		drm_dbg_dp(ctrl->drm_dev, "dp_video_ready\n");
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index cb37ad968435..ab6f4ed239c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1095,23 +1095,24 @@ static irqreturn_t msm_dp_display_irq_handler(int irq, void *dev_id)
 	u32 hpd_isr_status;
 	unsigned long flags;
 	irqreturn_t ret = IRQ_HANDLED;
+	bool hpd_irq_pending;
 
 	hpd_isr_status = msm_dp_aux_get_hpd_intr_status(dp->aux);
+	hpd_irq_pending = hpd_isr_status & DP_DP_HPD_INT_MASK;
 
-	if (hpd_isr_status & 0x0F) {
+	if (hpd_irq_pending) {
 		drm_dbg_dp(dp->drm_dev, "type=%d isr=0x%x\n",
 			dp->msm_dp_display.connector_type, hpd_isr_status);
 
 		spin_lock_irqsave(&dp->irq_thread_lock, flags);
 		dp->hpd_isr_status |= hpd_isr_status;
-		ret = IRQ_WAKE_THREAD;
 		spin_unlock_irqrestore(&dp->irq_thread_lock, flags);
 	}
 
 	/* DP controller isr */
 	ret |= msm_dp_ctrl_isr(dp->ctrl, dp->panel);
 
-	return ret;
+	return hpd_irq_pending ? IRQ_WAKE_THREAD : ret;
 }
 
 static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)

-- 
2.43.0

