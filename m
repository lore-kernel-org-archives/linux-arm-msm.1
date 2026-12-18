Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599398;
	b=AjE8qhLFZ2LWx5cCA0Nfy3R78I0G0kVRxeCXYPWvSOP5dHpdYDHag1xmkpMR+RBw6zvl
	 XnTkVCMrJdxXNzJ627DJsrIbd6rFvubZTKCqZL3Qr7NMO3VJnP87PI/6mOytJWt4gi9yN
	 9lL8NfLNmpAlURiJkAzeemPO0tIQlWY8wZGpy6Uh6FukPj0hq3gnDZB3BGo4Aud2NBpO9
	 /M8NEwt+3q1a307O74/JmTIhzYD6YAf6rQO1zLZp8BrTO534ZSMVUwSp2PbjCsLYSKHSd
	 hVPWqmnwjNokekikastLzChlXvHv4ZejZYW3SMFcCYI3MKyNAcJNJ1FtBRbghSHqWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=c9E/jkFSIH14UoFBlcI41Cr/ktpEk7sUZSzczDqlRXutll46Wz1y5ey0GeUJQKosbGwd
	 jIxLh0aRSJ9cAE1yXVqYL6JlPGMRtQF42bVaVWr1GTaflZ90owa4evPQAdrkcgzxX0oxi
	 hyq8PeZkzBsck4XoR56HrltP8DhdSgPgun2cDG/r2UCk/ZTmvjljVkorqQTXE6Arjt8XX
	 XhU0Dm1UUIT5Jpv+PEu3/FNexm/dn1ik8dhplPI8r103f4VJe9o49Z3d/TuZBw2EWCO23
	 pMXzNHxrepQXjg+MsAZ0oH8VxH/xRIseNKqWzWtKEsI3JULYFBt+OpGgPRtXboS9VYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nwm/fXp/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O3OD/yEK";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19261606A6A3
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19261606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nwm/fXp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3OD/yEK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx8Jm3972248
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=Nwm/fXp//gsfo7ga
	Y07cBrReURJRnDJ4uTRk3IJKpHAXLv3eZOF306DUEILymeBUcKcDtAVgXt6tpZtm
	wu0LVZEuyhLBg/r/4Vq6YFtOcdhMRbG4rYsFwoMVJ5Clm6pnjDgRkBlRkv6A13mW
	ocuapTdybev0f5PufEf7n+dTRwJIvxhOEWRIVl++047xA3V/dSxVpLhBXqUr4TIl
	C0PsjKfXyYLcwkDIl/6A7SMYY92ecA/xhZYg9qOOSBMJGlpNuYLJFsY8+xBOPd/T
	88Etq6Q4gXen9HGKa0FuIsyoACyFQkt0aqwAd3xrOBOmb7aF120V356WGad15N8O
	VO+aZQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang1f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1476088a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599395; x=1798204195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=O3OD/yEKz9nZgsBO1XvfjpUVCGackS5Ra+DgMmDFMuEbiZCGyTBOkKW9/5b2pxiExc
         FIgSq/IlV/VB+6x+fFZCtbDnSkAKrB5aEIDsduaZu76o/x7NylX8rwsg53SoeOjeVzxx
         19lLQoACdxjCfQSqgW1dZyWr40bamlCMEp7aExJAjug3lfi2dIxnWp4YaRK2dxXQuo8L
         ba8pcKCwH5/oGsM9qWQFUOxbtW2TT5OAQmB3apgRkItC17qHcPaOQpHbaUGY7HzQwURl
         LDigBNfyUWlhy1uJiOs9su2ulyCFe/2QZMRRij8l/JVkGSi5M8j7m9WqoouYwt0wdIEF
         G/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599395; x=1798204195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=D2ZxNaK00dKVSwlJC4D+FY/pRzSESTUG58U0I6S7vq5vEVK/pw4XfvrcqT/WjlUnut
         e0AfF69/ePJ/DfIbNaJrq3Zay+BGvPcZajG21jon4NssVzdGW/OhqJrKXARUfLvkh6ch
         c6a5Hq7WEQO9hkbRl0jVfA3wqjK+Dq+hQboYHGG837BksVg7xz9ibMNGQ2+mMyLHGbvf
         iITmig07vpnP8ciWQJLkMJaBO8UcnpiN/oVHMI2GA/C7hi8m+wXj/zD6/gvS4qMw7tQU
         tkCeD89W5je751yrfK6l8ytfQNZUg6TcFepifEgIuH1/kkPNb+7tS7UBDNsghlAcWkfr
         ASVg==
X-Forwarded-Encrypted: i=1; AL+hErGWJ5S2uGB9J153Dip2yIMn0li91Lh4EiDpLeUggL+Kltst1EWMNRtgBQUNhI0UEeWCkCncu61zwJzKAD9p@vger.kernel.org
X-Gm-Message-State: AB4q+uHaHKRmoNsV+YekjlZ9yLnJFWBUqWAvYX5eGZsKzRMovQHv6BDB
	89fXaxCipe8mHVfzcDYfEcf1lvl4woGrxi1P1xGnbNgkKG1AXNDYUh8uGba8KUgoHR+T2LY2W0q
	nSLdI/NezaDUEz6WR0rz795LZTcuzEG5nKV/J6BzU/6VNWAsA6JEzOj5xknNurXAQHmvM
X-Gm-Gg: AZFdTZc61LgS1hoG8LP1A8lEw5DJofU0kYdLTU++Inv9MTaggskHZiJO6f4s/V8STaE
	YW9FUwiu0tKd6XcdeJSEZKhTR3R4SPVWJ2xwh6mTdM2sRNOiXS5kzj5pDAe0ja7fTm2iC8UQe8l
	Z18jlwrcps3vzgX8Z05zOt76AIyuLyt1KkGHh/emJXfEhkau1jq8iR1vfvF7ame68OPTFVTHGSa
	upUMNnXYmTMn5LfQ9OyNoKG+/CSQXlebbkYIeU770Kyts9PXR7etjQrCDSb0QL17amB8CDvWrx4
	f4mAURtJG1rlh8soiewxbQzT6wFcNiGZZTqrnam5zGquswyjeXV4Dq7lDEYAHAqkK2VqV1S787a
	GhTLMe1OpH3e6ctTTE8wGh7nsxGv5XvqugRxyHFi4/hij+xCur8tv0WyEv+IDjUvimWS3eA0xkA
	QhYhyYcRshZNw=
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149535b3a.45.1797599395153;
        Fri, 18 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149485b3a.45.1797599394690;
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:39 +0530
Subject: [PATCH v7 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261218-nord-drv-dt-v7-8-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=3vFIiM/+xM0ORfH1mvlO5g1TeezVaG1Q5fMcFkNIu5bkCptzEE45xAyFeBQ+dx7HsSmyxKchk
 Nu03Kn0SHIIBVHbpZOMUQsCgImUodNkjumYc4bS2Dm7VMQBpMHXS7sH
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b2530a4 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX8F2mCYLqZ61N
 snkzm89LYYC3xjSCRSF02Yy+2rbLx7kulEed04D08MYwQvyD2Uu5QnPdh8EZED9AVz4L67iqd+j
 a3tJPG/LM7MimtpXW+ikJFTebKkeE96pBAGRF81VoK6E6OxIfCgEYLC8UnEMFZCFaOF3r7+6zKf
 qdphkSe/C18k7Nb8LfX0RI4V/9yGAXZB7EzUvpML41tGgh5CGIJehYmp6oAHltzYP4KPlJjGIvu
 eiIALc7QnZMchzw3xhZJ0LgvbBX7/p4lLgrM8kCwTQKfQ6u1GIulqVVSYOe4u7AaMMmqi0odo2N
 /TiKkMx7834ZHrhVuQ/DWrhEr8eB2Y0HOjPvOpYQQSerWtKt5vf7yq4Avh+qFv6wq7C0U9cHiWK
 NelRQ8P4U0VwifU9GBMe5KiK1zX4mpXvUmCR+xjBtHUmMc4wkPvX1/O5kwZAqZ/3pZFeaB7pXWl
 omzwlLoOX2LEfMJWn0g==
X-Proofpoint-ORIG-GUID: EfmcU_O3i_vZ5K_ZO3FoElFN9LzoDqGm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX1K8VM9qySu+W
 jTZVT7mklUEcZIiPMhZixVL6/FhG/bcTGP5ugL9Sa92VukDo8+eoaif3J7L6w0lUl0PjrnCjSBV
 nny3ffmIEJFuQJn2X9hRRpphM3EDGAw=
X-Proofpoint-GUID: EfmcU_O3i_vZ5K_ZO3FoElFN9LzoDqGm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

