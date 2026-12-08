Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727960;
	b=nDOvbP6paq7DAQD+Zzw5dUUVeRKZPIDPsuD6kGBrnGRKPOdlwVhFbHBmdqYzqLuZtwcz
	 4lJviaZZEAVhMDIBFkeOeox6WThmdwlAAWxSVKo85az4ww3ab7CSqCwxaETPfOGgfnaLm
	 TnC4wccK9sh6JktXG/iCjSfHEpK8x9eSEifVXxoRp1LcEgl0GhoS9Wk+9R8DM5HkEOMR6
	 5nZZgp1SGNToddLwzKyNbhLs13t068LuD3jO68m3eFiHsuC2EMfaACOLPi2DSU8MDvQQB
	 9rjks9O0IstUwixeN8bFVIvlURKE9eWVXFDLlo/PmhN9YJIhdLnwu4fSCR75rcVFedw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
	b=WQKd2MPdtTY5tEAdbyerB00YwNbfU87mt9SgyMGAFq0AJ79emdgpAUU134ZvxiWDW0ey
	 joJwZ8NPbnWNfVAk/021KkV8q86tyMkpmn/tllOj6N1ut1Ejv6JhZ6vjAHlP0UQUx+qE4
	 M73Lwsf/LDUuxoaNy82CEocNoMOMEXCyxdQt28wdHQyIjtTLVw790lQCzydlTBdX4vgUC
	 0fnyVHixcSxvQbmxxuLvH1HC11Rg6/aN3ZWEZpqJd2XOrhWaC6A15OCSA2ngg2Sz9r37l
	 /vymOmyq6jU40EPnbzZFm3NV0p4L6h7Ykx/nvgwJl8Z77j9UaZxmf9014aVD5rpY4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjBUlz7L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvzDt0cG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7486A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7486A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjBUlz7L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvzDt0cG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86HPat2547690
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=; b=XjBUlz7LZVsDHAWY
	1+n7O+5pm/FtZIGbzPYbFHCvX3dh7VxnR6i7PZExE6ICYY79b3GTG/qvPdLujZ0E
	Pl3IpXpFlY6s597C4gztTLHnawiKRbzL4CLrfFrJQmkVkrPq9Ms8TSwWZytgR5eo
	O2n/1wVgHlGh+otZtKzIcdYLURnI+fiUbuUS/9TfahVPUrAujW/WaUiVUHUrrPht
	jjdhNXXu2z71cHcb0Nc9tp18tKPr1ef7AERQB1EqOVgA5kYHPfIctFVp8EM5kVFT
	j6lRHgOEcMr41Hl35ijm9wAYezR9Qp2n6oprTDjV+KUsr04lDKeTETNgmfd+X+5D
	uPSF1w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bapu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:05:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so434776385a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727957; x=1797332757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
        b=DvzDt0cGO7j8yY2NrA0C8q95DpD3mg6sa/gFouIn4T5NmNLlanVB81kdTuQiswjlL6
         VJqyL7ShY99XXGg2Bz8l0Vw4oiH1IVF6guF1rzxCG6Ty/VP+v1ZFGKult74aEryMoTjJ
         wbxPDZX5TUm2O8O/G7dDLLBTNlyBN7dDgOJ9GZ0f+QkCn2Kw8yNaeMQ3XkLDJ3nQuXov
         DfmZE3D2L3TpyOc7xUjXNprgyu5CbasIYHF/magNS30X9auGmy8d0uLF5XIVa2FWwiyR
         yYhPKPKSXIbfkJLFSM83NLLnroi2M0tIRdano+TUqKj2Txy1iHlGiS2wNFukcHZqDSYR
         iY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727957; x=1797332757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
        b=PEwYy/9kiS4r6FWwAkcyslyNRFjjzWIkvDpF7K2vdLaLUPvTg+jeVOabh/53ZCUv75
         R2FLXtNL7FWzWmOHJXtRRB7ecYFZu3CRpFF44X0PAwFegJCVTi6xW74bMuFpd8HqAG/M
         p6CI0TbKPkwkK9CGJbLvf0bD835IokHlvK+e6Ct5jLBPbWa1NhYF5YmEoG3qXCbOUzdk
         I5HZn+dK3G1dM0es5R0nurWt7D80L8XV9AMnGTrK9MAUBfj2glzGmSfXiwgfSlLXkDMH
         4YWzEEe0+n7KVq+3z3tQyOFebOwGwnNWwpva+VZkPqw7EFV/3pLNYG6KS25wxiy83jia
         4XJA==
X-Gm-Message-State: APuU4Z/kB+PX9i5zYFEfhe1C6MPEuL8/e+SFYmwUN2zqmO8jMu/Akpdc
	B4GUzfSOOpNkiMlLLDmRUlLeNQE4Nlgfbcg2K7BEgGbab0+A8tRYnUx5CeZFRlu7umpJ+4JD6OH
	O90ABhifV0v7QitDVn+rmWhhJjUJgiQO1+eJN8tY4tmnrcM7nXSHReue+xumaymHqbHzc
X-Gm-Gg: AZFdTZfGPWRQEVEn3QijeNDf6QUOcnuO4iDTtwAhmZNHt2u7GrmxjOotgmcNh5G99ju
	AW+XnTrna3EJZIdzb63rlFb8F4e9zlmIjXy0LsuV1m/cegt6RV5XxSDSkK+fhkMjGtYXR1ThzrN
	IY1qPSQJNsJRfFyYg4iTQyfOhbojyvP2jvZ81vp2d2+i45gPzB9YC0J76B9A68q4UxheuHF1ffw
	OrB+2EbjmQP3XKXZ/y2e/Z7eELP+YPCuxnFvVub5OdcBvpSAHArPB4r5O0tsejNGezNRTz5zMnq
	Dp3apPB70rZlZV/Wij7lP/B+bdpYSajxfKWLZ6/ly6UmtfApsfTHfnjd/nYw0tZchs+LWOmdfgi
	/onXVZ1hlKwGAGsosMP/v86vRbIVsHSoxTGbCExZyuSVN1CHW/ioTgcGeGmCDL0QUaTTAH55yK0
	5e79B+0yyd7PnF06Sf/0H0VweLRi0LyYOt5Ast
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94a827b79abmr2094819685a.30.1796727957367;
        Tue, 08 Dec 2026 03:05:57 -0800 (PST)
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94a827b79abmr2094815485a.30.1796727956754;
        Tue, 08 Dec 2026 03:05:56 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:56 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:27 +0800
Subject: [PATCH v10 03/31] drm/msm/dp: add support to enable MST in
 mainlink control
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
Message-Id: <20261208-msm-dp-mst-v10-3-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2555;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=JS2YBuokegO8BUnehFgCt45WefDveU1tO2L3uDnYoY8=;
 b=AK20jYJpYuIwZmnutM8RxHyd+GQvbMTZKs9YXke0A2HyQowrhUWHeqCR9UjHCxFDRw7dOb8/Z
 LvSvXjfKCleBwFaCbNiFKEJhWgAsdAYSCvu8R5Q5U3WV83X/Py4Tng2
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1nH+Amw7mhK6
 2a9TRAWoAkVxZj3v/7hSgzGL8ldIyxlTV8EG7HDCgBy1AtqqYMi9XvFPhJjXO2xwrp16axIoyc3
 O/IVbRas85Ra+lqyZZ138RL9ztY/zA7rHc+MQ/78Tnamnim1FCJnXTGgT2MrOxPsFHVqrF9ss5v
 Ct+CQvpp/sVCd6PuyNOX8IkluQXxBMkF5DWsRM6VStdROqzAK9IBvQjMwuW9NT/ONWCHMq4DqXF
 3gSs+S/CWHDAJQLgZfQ65qif4s9M4VVRsLaF19JKHS4yZJ1RKR+qDJU7G+D44l4CKs0vMuBgJre
 wtIY4gumF/3Z/hwhXF1I4wFpqF9bsdEOMpLUIg22vkGmk6RSnoDnhpasKHfCiTHa7f7Op5D0rq3
 OIdlny/fPETVoQX8kG0MMgJjAATgYvqWEcqrk5CguTnGTPOpUkRdecxXT4bmBMmTgQincpx6bu0
 V7zQruq7/acTxfJTNMg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17e496 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=GJT6Fafo9oTAj6z5dyEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: ZzQrsdbY_umLVCBv140RPcykznP2pooV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9vDkSLbEcDoj
 DvRPTZh5rg/CAju+IjrrvxWzxqLI2Y/9AUXmQLx3uwchEhcGk+1dapW/Q/DyIPA9FE2niNz2/Wr
 Rm5USpmzQqWBSGpWq59iP1YFD7wJm1k=
X-Proofpoint-GUID: ZzQrsdbY_umLVCBv140RPcykznP2pooV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Add support to program the MST enable bit in the mainlink control
register when an MST session is active or being disabled.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 16 ++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 86b6e79913e3..9b8332c16f3f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -276,6 +276,19 @@ int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 	return 0;
 }
 
+static void msm_dp_ctrl_mst_config(struct msm_dp_ctrl_private *ctrl, bool enable)
+{
+	u32 mainlink_ctrl;
+
+	mainlink_ctrl = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	if (enable)
+		mainlink_ctrl |= DP_MAINLINK_CTRL_MST_EN;
+	else
+		mainlink_ctrl &= ~DP_MAINLINK_CTRL_MST_EN;
+
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2689,6 +2702,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_lane_mapping(ctrl);
 	msm_dp_setup_peripheral_flush(ctrl);
+	if (ctrl->mst_mode)
+		msm_dp_ctrl_mst_config(ctrl, true);
 
 	msm_dp_ctrl_configure_source_params(ctrl, panel);
 
@@ -2743,6 +2758,7 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	phy = ctrl->phy;
 
 	msm_dp_ctrl_mainlink_disable(ctrl);
+	msm_dp_ctrl_mst_config(ctrl, false);
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 9263e61c794c..cc74b1ed628e 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -128,6 +128,10 @@
 #define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 1)
 #define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 3)
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
+#define DP_MAINLINK_CTRL_ECF_MODE		BIT(26)
+#define DP_MAINLINK_CTRL_MST_ACTIVE		BIT(8)
+#define DP_MAINLINK_CTRL_MST_EN			(DP_MAINLINK_CTRL_ECF_MODE | \
+						DP_MAINLINK_CTRL_MST_ACTIVE)
 
 #define REG_DP_STATE_CTRL			(0x00000004)
 #define DP_STATE_CTRL_LINK_TRAINING_PATTERN1	(0x00000001)

-- 
2.43.0

