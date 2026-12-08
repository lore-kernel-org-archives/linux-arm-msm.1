Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728075;
	b=ooFURUu2WGCYQaGl7tiJmPJMoa3BfZcTHu+s/umVAWQrrywUgpjEP5/HUyC5uL6JC8C9
	 OtdeIPRxKshfMTAk3JBhtysI3wb03camBYB1T8hINKJlnxBZkLbOT6HICMKReLfxTJEmA
	 EJR3kVNInFfFboKUbzv+3DU+iU4NZTnew7jWv0d7GJwvLBq0xXzrVdX8wMPgbvAxycKt/
	 zJ+1IYfclnLcXnXimtGU+llV6lUeWjN+hssqTVdZUu/F+Qlvrb14gA8FXmBmcIVMuwNAZ
	 ssvtiu9dA8bwpjCcdAQBn0P8hVb5Snxz1j59SKxnwTSylQukGiO8iHbr1yhyUZpovJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
	b=SyHnLdXzH5o9oMRSAOWoEVARSn1xzpg+IdX7NAwM8op/tgJbNLKb3dpTbDEj6GisUHuq
	 8v1wN6PSfI7gwq/PPnoSmepWR2T5Int404v46wB+xaz6SWRDstk6d1NRgTQgMX3Jjzd19
	 PpJVsVpa7uR0o91yxY7W7hAxOZ6p16CS/hmvlAOsvOOESvbmgDTzyc6SXdh9RFE3Oy3iI
	 l3T88rGoDFhsYO5M67kHaiw2uxpMk2RB5bPvU/kVgJYT3GULNvZrDnypLvsPqQy7RgMLU
	 4muNOBkE2dJOu9/R3x7/cThna4enZWDhIbV+6hbJtLYBi4++cVRgaSmSTzvmLDsHj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE8sQjhB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHAofEfk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2363D606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2363D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE8sQjhB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHAofEfk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886uKJ2871964
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=; b=eE8sQjhBWmUTmphl
	SZUCrlvkMLi+b46oCYtuLtOICdg1Dylw1HQjVXnB7lMrS/TitUx4n7GsSr3tazOy
	IIxu4a7CTtr8Npe2BPhquNJkJv7uNOPU2XiqR0E95dc3HobHai2VDCRt+mZjnXVg
	MZI9/YUYp5j6KX2UlwGOHAaYpTuh2Vi5xrASoFXC5hSQEh3Z2ScDXXvZH3BB3tMV
	xX8Y+q1UTgIz+rjRrGrHwXvavrk+gRa64vxPS9h4blk4CwnPA4V8LVovOLsYS86D
	1FHPOxTOdlIp8jFwtOQnTpBzFauZhTFxRwLH9QBaXV01ACIuv78Go8ar4ounFj7q
	a5OynQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8mj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so1162504285a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728073; x=1797332873; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
        b=RHAofEfkBv3h085UY5ujsdV/g4GfvJ8E+ER4iw4sfrsovsiIQ62WxG4daoEmINRloW
         8uXUV5+4Ls0e0p5RheuN23P3SeimE2zCFQ9NX/sppTv6UsEzI2m+6P4O6W1IahRaSB8e
         BaXEl15qJ9ZWaysO86xCyYV3B5tYCzqW05b8ak0aKStmiFuIwXL/K3igB8s5XNpPS3kV
         aNtYg0GnnPngd3U6pXVmclff7Z/fPtXDJeg2ZY2cIDMcdiphfuIola/VV3qg3HE18ppj
         xC7OUxhHn2CSMdSf4WOpueGFIxxfFvQsoNbQ2zYFoMWvgWx2d5XoKT7XWNq6/EEwKuFE
         CFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728073; x=1797332873;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht9i5rm/WLQmkrOShCEBRP09tfGOw66Lr+Mr3F1D33M=;
        b=b3brHDFsacJKGtkURIXXD6BzxKp1REx30pbC6iuV5npMO3SBhEtmbysouqNjGfOR1X
         wlyv2HRs1Lo4Ovj7KtxMD5kGhNzau5S/RcbNK73EGOmiOX4TYXDeu1tn5nGjgKscAc2h
         78TzljUXw4LzWxDp8mvsuCHH9IcWy1uORzOtXfWpMfvu7Ew7wrj0ul9X0SU6RlUpu0y+
         VLlnyfHeU7mlNtS7cdCsq2zooPf0ptd/JZDrBVrC+Tg2shaMEeELoGeTf+nv8UU/0hZm
         vQ7KIE5GOke7pc+peGTmJgHEcbGa4AhMfDnNg0erwZJzSO6ATdip7zbh4yosuiQpv/nn
         V83A==
X-Gm-Message-State: APuU4Z9c5pfB13HScLnsGItCzAL2VFBILFwfPP1oazGsNcKj5NyEF/lV
	2z14SXhEjvKccvbJR10CDHaRhr9bxUPmr9ij/mumyh55hyytuxtFzvEa6LsC//eVLPvE9FS+oPx
	4U8cI4idhIEqV43DNPcYSK6Nr4aQ8qxcICko5dGLGr6W8AxWHB23ZPp131yLdLatspAKB
X-Gm-Gg: AZFdTZcd8eZEyTjUmEtt4E7wWO+6aWYsEexuW1FVGEudosexsZPMQzYPWUaB9WColqZ
	H9G7vz+8KAok+YdZ1v83d8gwJoM5468h5f23SEiwk2Ak6/M4WEySw+D+mwrgsT7jCWtdY1jbZmL
	S5Bjj+4/nXCWkm+q947cQwSfpC+dQIupJU/ERMwo0ZK0brfT6Ewap7RfmLVGUVUr/QeDZ+oJykN
	J882roLWMHFykijR3yZcj1jowrtqedaM3FfmaRs92Sxl/xGMp++L55EQKCDYwLkzcINq9syAH3G
	O1LIwE6cSZJhbmxfo/SvFra9wpK0YDu+jzTOkZx8iD43/J39oTfZYfiIbMQR0NGq5akX5lNg/NM
	IQ+BNkm3QpxR6vQwa5G5oNWiSec9c0sZcjgv/vSGKM7AWy9fiy6MqfLdMabDAmiq5vZ6wu9ic2W
	IufLGRQ//JOlfYx/J46yAZaxc723Zhj7efgHAv
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id af79cd13be357-94a82dfefd2mr2124358685a.59.1796728073308;
        Tue, 08 Dec 2026 03:07:53 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:944:14f9:8ef5 with SMTP id af79cd13be357-94a82dfefd2mr2124353285a.59.1796728072672;
        Tue, 08 Dec 2026 03:07:52 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:52 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:49 +0800
Subject: [PATCH v10 25/31] drm/msm/dp: mark the SST bridge disconnected
 when an MST-capable sink is present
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
Message-Id: <20261208-msm-dp-mst-v10-25-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1399;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=gK7Nl7DTdekgV7r3qEgDv7BdfFsKIAK9jlanEGb296U=;
 b=jQ5ivO/zCR0lwDPiDjS1QL5Of3FZl33zwoVKEVgAqJq6fB2ZXYncPzzANB7s6Rvu0UyQeeJTL
 +stQQ+Hj9XVA5gdjnW1QvZtJeRMwgQVn/bSKD05KIs+E5VvbUo/Du2a
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: NN8MFlU7nE184euvo9xH_oWAXlNFe0eo
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e50a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=vdiRzivskHop3RB8oiEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/SELvkP7W4jq
 WD/mE6F5owTLm5MyZ6jxbx0TlR2UHJkRcHUQZs49QdCGYDyMYpqf6ExQHbZF/72XQT1qivKCUMU
 8139pY6qLv3ELE/Ohk0jAAoDs8kxukA=
X-Proofpoint-GUID: NN8MFlU7nE184euvo9xH_oWAXlNFe0eo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX03aTykZmOMeT
 fKX0P6GgLm6d8ORMvkwvex2VpzntksGrnyQ0Nmw2pMcmc8+vkEo73OSlLF5FCx7Y1zRKYEQVHWm
 qQ1ru6K1zexVWewuIj0c5YqmFLR+vCn0RVGzEkOnmaFZORgPj8gIOGAUFqujghHWnXhuPlCDgZd
 qU5ddKtxuNfoF/48rrK1Fd/22q9GFe0csuUNRV+wxfskPWWRvwO0ayHMFRcXCH9/RUq5oZhRe8B
 yzr/yijk8J7PY00MObCohO5kM6Dt2eFrd1p/dmDenlwdadLI3GzU8+CX+QhoUfuWBNGo72jqKJC
 gsTIuy7oi+IZ7Rg5fvDGL7Q55RbJD5GutRXo8Z/FBwR7KvG3iabP/gCc2UlS2Ev66GCHx66i0Kg
 JpyG+ABGvngqdmgxk2x2r4eb5ZK3yQANhXH1dT1F4NPLUaddxFanR9aAxIERK41mZvnMwIGIPEL
 41Tq7J8RlDRAu+ijbYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

When a DP cable is already attached at boot, msm_dp_bridge_detect()
runs from the connector notify path before MST has been activated on
the sink. The DPCD capability read at that point already indicates
that the sink supports MST.

Return connector_status_disconnected from the SST bridge whenever the
MST manager of the controller has more than one stream and the sink
reports MST capability, so that connector detection is handled by MST
connectors instead of the SST bridge.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e99d18ceff44..cb37ad968435 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1067,6 +1067,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 			status = connector_status_disconnected;
 	}
 
+	/* Mark SST connector as disconnected in DP boot-up case */
+	if (msm_dp_mst_get_max_streams(&priv->msm_dp_display) > 1 &&
+	    drm_dp_read_mst_cap(priv->aux, dpcd) == DRM_DP_MST)
+		status = connector_status_disconnected;
+
 end:
 	/*
 	 * If we detected the DPRX, leave the controller on so that it doesn't

-- 
2.43.0

