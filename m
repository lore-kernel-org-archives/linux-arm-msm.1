Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727965;
	b=iMyENquC2RbZugFTi2LQVr7zYaTbYFHC5iBX94upVVM13MRYguTckUuBP2a6cg9DtxI8
	 euRbiG3mTp0L43PYfrqCdH+J7MO3h3NSQT8Im9ElmyYLJFOl3lbm/JXKuAi3325bItfAg
	 5XhUBDJEz/kQCQykVKwXpXI//JhWsaOl/lT7eGkpa9FSOc5vuBwOV0V9n7lhZDi1LzGnY
	 M7D/VWYomBwIU3eJHViVG5iMUNHw2rdPyLHkk41jvu5Im63iyyXS9dIls7nd2Boyx9s65
	 3U6WdvQK5zKxbkp3785Zox5z7jMuqzFr5IW69kwXf645J1Egxkzf9ZJcCdlivUMsTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
	b=gFOy7saTtVBC6zKOecj/88j6/4PDtA6eEW28SEq6prWmb6dUI5+c1J7w3kw2cnAZEQ/P
	 djskzclypGd0q7vQe52sf9TupiuOzVOzOSUCR6HpWcn1AUfgXskj7N41HGSpk+Qm3LFp0
	 iJTtiU2zW4fOyR9+faHzmtQ5QyuTUDLqNX7zhP9kgXJIx7yxJG+oZ3W9JpGignL8AB9Yr
	 j+PAfK9m6aTkhwwsCdq//IJ3A50YUuw+OHkBjHO2qo+YjfuWf6fTdmwEAT1aa0WRe7ncr
	 qmEkYAgq1KL6FJ7mbQFATePL58a2tL3aFxjvRm/dVpZUNr4gYLQ5t7VYU0JdBCpsgxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KiRJq734;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbgUBE4l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C21606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KiRJq734;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbgUBE4l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G04M226103
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=; b=KiRJq734tJPJzYzA
	ERV29vgZXxFFnv4rgazIWf3awexyFE6DrWF1iOK2iI0qH7p8FccVW0lEO/vI/iie
	WtUznULlM46obHZn9/HM3I2LW+KB2ZDT3nF7DCQONO0prCYfYi+UGMjYagak4scV
	/PxeGcNKb7Zwg8Xs3DH40ZW9RFAWgxgFfWZ9lw3G1ykbmwgAkFqZGbn2t8N3Q8WM
	Ii5yvNTL9wP4choxd5kLCNaPLDYpMcSF7DrPI0FdTgoLRuIPY4wzpkWzlll1elql
	c/3HS2M/+Xikc9rAILAe3Rm7e3ojBDGYWTE7IAKufTDUxy/QEA9ZvpG/NVjg7Cc0
	PTeSEA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjq9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so1014345885a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727964; x=1797332764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
        b=LbgUBE4l7a8B6/uYcnowQB8sGN9K5gja/u0X2oQLtj7H4MOXayo39F/QMKzJU27Tsk
         o2fm0l3K0GNfGrUC9YSqNgDp+EKInjngKfV/kM3Ulmz/GTUG1P5Y6Pm8u3dXr9uwfqKn
         f4kE8LCOcfnV9moicwQPKo7SNm9J9kVwz1vQqYbCX65w+Tl8UQ+61hGAfYoOY0YlBJAS
         azkkpA/PnXsm/fdRRG2yDTEVWc7STsr931T4sWd4C5Fznfkan3n0WyDF3pQIsGcWlDXg
         PoILrh4ai6cHcT82kjr/tDO+IouwVOj93u2o0Cluqv5pIRENdsF0ayTRjHK5fkFr1NvP
         /7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727964; x=1797332764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
        b=gdOkY48F7LhcBgSsMWYRI5268tCg/nq/KTK2hv2b4ieAnjNPXFd7Qc3zRH9XNW1B7W
         vjsvkFP9YIwmNkR64I6tQ8EOy3HikpmnJzNfrUTMgNKqMKls0PRA/d0B2D9Z0PjDrxL2
         WuNqfS0a+Ze95nLHb1de7upNJE+TB7p3APYZKhWGaFdTfpRVWj/9zDS2G7y0tmmNITKW
         BlAs3zb+Q4YHSEBBT5wkjM9BG/KMn6dUhMwuNKVUO1OEvVkZqARyeMKWAu2LOn5hv9GW
         CSXbCM6P0PpwfX/YOB5UVmmMbFqxMtqzS2R5sfyKEXfmEQG4dR/ZoLPUcsxKrHLo/QfN
         APYA==
X-Gm-Message-State: APuU4Z/RmKV5eBsNXJZc33cZIOm8vqHlEQPjdvkByO0MBzoDhEYoqOAq
	5KAj0M3JCt8NkZQ6R7KG/ToydOwFUPAxKaByGOvWUprL6IALsJrdE3tlYBi/dY16fbxoao0vAGk
	HRUl2mtGJktd/2MX0LWpY7mXNmpP8NEU6IGmwiiS1jHo0e/GYwdCjlpOMzdlSClPCQPkKuYALOF
	Xv
X-Gm-Gg: AZFdTZeNvRXqJliL1c+T9/JG1T4M6S33q+WxTzkyAZZaJ+HHmFVQTiLUyAgN8VmbNEE
	qF+vSxwrnbNhC/aLvj2SBpMoLcxRepJoRKHP9MpsnAzUvQnMrJSwzaqdGc04bAYyk/66ckTiMvC
	TofMeIezhLcfAILcwuXUKt23wcg9WOkTtBWKVHJjUPQE1X/RWKUcPsEfzQxBuiBcJwdg+iR/+AF
	bbVUhVvvDMhRdC6IWO8o45rTNuGgQxEwp/Ql+CM9OF6Wx6Gu0mQb726FS+9dNM51Dw7LycjBy4Z
	blPdBwHyLsQIvrXMAcx0VCFm8L5W5KElMc3xKiKwlpi1EeMjpGqhRV8wo9Km83Hv3VLhxBEvJrd
	sR7KsfHVPb73/YS9g5cOUDvoSG6oPiU9atjNAb4NMgggAGkLLpRXxhRnYv0K/4nmvAr/1WCRzJS
	8W4rHRGYLTIgYbL+Lm9L4siOb06up/C8nwjBhm
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id af79cd13be357-94a827b94a8mr1808253085a.24.1796727963595;
        Tue, 08 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id af79cd13be357-94a827b94a8mr1808248585a.24.1796727962990;
        Tue, 08 Dec 2026 03:06:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:28 +0800
Subject: [PATCH v10 04/31] drm/msm/dp: no need to update tu calculation for
 mst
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
Message-Id: <20261208-msm-dp-mst-v10-4-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=zeYqraYz1Mqiupm5jgKbh3++i3O+2GWKkid5Y8MuO6s=;
 b=QUUM6mpHu2eESKXvaLhIxC1MRbZrd0KVhhB9oU+Mf7mfJNY9qRd7t42cDO/xXRpIcOhR5oSH3
 ISbk+VevH5PBslDepUSVhyc3q2l5MdJmjy+eVXGQi5MXgxUjkwc56rx
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6C5z6slQiJvY
 V2Z1TRfQ9KonuUzQaAdSxpl35zpTlLULtv/oZxBuolwRD40Qv4h4XIi3RZjndaVPjB6u/oiIwWZ
 ar2vaKSa5NyTstKqZg4iJnk0X/8qy5VK+Mjpbhud39v71faXEIWHVOrGLRk3I3YSVTj3RandXeh
 P0DiiR9L8E0/g87GocUzmBm9BXKwfS4rXlFH7+gr02qEzFW5IJkQnb8j5Ca6Gaig7uBE9gYb4gt
 b46a5JVREynZVSt4VKUC0WZ3zc6CC7/32KFu2kbZ84npDa9+kMWNkOIRkb+Exiswn5XsnmuO1Kc
 WQqK9TjAXDyXxBe0e3NdcgyLj7AMgxEaSSNGsLOpZ2vd0szKCBNy231yNY+MmIeGk0bWTE+xfjy
 elBMUmQcGnXXX/8QiplAuy9cXLM7iYPYLhf+Gv8gJjyEWtgfhpc1VtLOzvELe/d9V1jaYXceZSU
 PEcVU5q+evXD3kC6Eug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwHQbQW2fYz2B
 X40qme5NIRF6ts+n6plM3EagJS58TytOfVfFgk9QdauPL+CQn1iEsTlL5ATtEAZPq0Rwu0XIDKx
 D78VhtW3AUc5QQk1xbCEenIsORyw35M=
X-Proofpoint-GUID: kRHFVZ9t2I_wbjQHqNtEp1eZhs-izbAT
X-Proofpoint-ORIG-GUID: kRHFVZ9t2I_wbjQHqNtEp1eZhs-izbAT
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e49c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Hn_uEZNTG89lqFF_qI8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

DP stream is transmitted in transfer units only for SST
case, there is no need to calculate and program TU parameters
for MST case. Skip the TU programming for MST cases.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9b8332c16f3f..9946d48b0ddf 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2712,7 +2712,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_panel_clear_dsc_dto(panel);
 
-	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
+	if (!ctrl->mst_mode)
+		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 

-- 
2.43.0

