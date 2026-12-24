Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092105;
	b=uL7DBkPg6fr5UVfSw69G8cr0dWHGCDdVX9WDMhwGTngR+/RL9rcFEXeylrxPrI4t36pS
	 PBA94fci7U5QoSqFjOUCV8Yox2GeC3SDZw8XBfH3I1lkBCP8jehrsj/lVhiUk7sNVbVNC
	 SZxdxkakKSnwssXHB5KdhGTZNaY1T9uJE9xOJgCGbEKRSVFzlfvturD/jHeN5ltkhg53h
	 qJelQnUrne3QxXGHYzzeL+CdByOC17xrkkWd5SVjPGL5M5oyZy7SxJ9uxAO3zYe7oN1Yc
	 d7Vzaowd9Q2A0OiAQQxyx1uXmA0TInRrqcMukrWzG8aI8D82s+p3HpsJzp2SVGNmjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=3izC8ACHGo9FNzSI84UfSrgj9+RVqcjLm5upJ4Rn3zR00km4jgjd7vzmU/k4pBbu9TDj
	 y04c53BR+aGD5U4t+mNna8sxFf03S5v9xsKAD3e4UG6jEI0C5G32QoDx3zfiIrivV3rcW
	 UGwksa86OOt3mSDJruFp6C2oevVK8dLJueaSQXYkIoOCZeBghNxJA3SZjZVZSs0/m61EJ
	 LMucHGvGdXuhRMDhibG/4nj6BoLRzQE7RMzWjb6mBGZNJ+P5qac2cg1ZfBExkKueOq3js
	 hT+lt0sUCNUMMdhCYTjDWFBZk6Azq1kgCacMyFZkTK9LTcaM6rqzNmXiZfZMr9U6r1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QPNYKo/C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC45606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC45606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPNYKo/C
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SY1F274586
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=lIGEUG4ZeBaDbY48
	6ttZMWwJe4uOg455S4l1mRezaPXB+FgbiiSkRZU4KA3HEieaGqvuHpKgI8cznpGy
	psMDuerr8J0Thsfpd95nyaOm+IshYPywGizWn2maKzJso3d1bPLOF4r+iSpxVegr
	RN/lVFDKwY54qmt8cqqguECW96FqeVFhzHxg/lKnsZOwNuTHEL2x72x3bDJwzif2
	w3TUUk64OWVLLKaSqcl1SeIAx9vEidPKuRqoo3fAiXeNSA+QY7C4vwcmVoPhTuAA
	FunLPwsuXT+A0WokBeQ3U7syEelWHD7fqhv9OL0U3JXXi9KraPzaW61rg4wE+FtZ
	fvAssQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbcjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:43 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2041384b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092103; x=1798696903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=QPNYKo/C+UTmz89xFaTcDFJLY8ThHSeCX1v9qnxzANhPzopNEIeGhvhKA1IuQ0MuuM
         hq26N118qV05NRQ3yr18E+9yG3f6598OMGn3tcaW5pZMJjXw72rj0KVGgrHaGzWE06iC
         5Gd+n2fPGYQZhEMGvP13Vv59fHrVbqoPCnOAfvB4dVLufatu5otnUJYECXfLXfX8HjaP
         Yt2qMUDYw0DuZv7eijqX8BC/VDCHTO1Y6hORBpNGWDsRaG3YGPIO51LLls8riW2xmvuG
         KGqT0IUfHtukgAit4RsyQ9uXsI2vvNLCU04K/xJcgBo8hxagq14oLeXlibplrmEvM+R4
         QVig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092103; x=1798696903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=WBDqP/5XDn+tI11Fv9OoFzptrsp0bbM4EAA34VMP4kUWKzKik6bd4ZF1Us1e/hfgTN
         zG35rE3gvraOBYPB3R/d761ZmyTrvrHOJGRPx/XyFylDM7Kk/X8PUjVVfdJRX34CvRHo
         6Wy2eUa9ccn4pFi8Vu1QudYKsklaXr6qUjjIoBGQIpBgkLEI2OtS5RUOU7p2v8nYiMJs
         6YGECLmo7UlqWzg6WfCBltggGpb9IWg5JjnfxWlLpxzv8oJmeVwk3TQrni1uuJKksH+y
         9Vg/FBrhBtm/hJsE23Ht99H0kAOebxooDhWJHyfPeidKOFoxsHKtAMAWplQnOeGr0Id0
         cj7A==
X-Forwarded-Encrypted: i=1; AL+hErEcVHdmOLgcABcqFi4NgcifTt5r0usCPv5UfCmnJgEAr31rwHmXyV/eLTeSHvruOYylV3ywSg5UbgEY6xbI@vger.kernel.org
X-Gm-Message-State: AB4q+uHVTASzM9sV7foRpfJJaXvExyvb7N10MoUphLK/TdvJvp5rrGKA
	jnP68Rn2t1pE9IYsKWpxFXEPWPXuyvM/WAE4KoYjH0v7bgQFi1UpC5yQheBznxhyu5camcXdulZ
	kxA8XHGkqkZCZHhrLzYHUwgFDoJ2h2rYfQqyC3Q2FHHj1cX8nGm3783z5jMhKphUxoU1V
X-Gm-Gg: AZFdTZcoK2LlnaPt1PAo1eENP9I+t2Gr4CIsSkuTfVOVigCDOzK7RddWAqUOAnfGy3q
	4V+2RII7pTYl9sFmhYf5Q05LiQLC9OxNBbRd/LNhxbIV8aXcI1g7j2/C91jGUqG8KACnPL2HCX6
	LE6IYWZDuezbXPWWU01iN4tRcL+MEMYDgCgAddurxpxhcV9wxjNV6W6rg/YH3q9DphCvLJRMgNJ
	d+4SZlb1gLJkcQwZsV3Meq0L7bSHcs7CS1B9yFv7oKn3uoUPIaukhRuw9rSKhD8zHsUVyRbpEv7
	FPJHQMKYPPhliuQEsghKUAwTwicZaPmoLlgixzDRcdeNRWsrLMtKnzUjMe0pq3opBMl5HouVvCZ
	Y6Vz+FuyFiUMk0vff6hpxXSbtznFpetr5K5+qqrUQJ0eaS7DVTUlqscnQjNSc9IekSSrCEj4WFL
	SrW5wG0Zh3rW86qO6z+tU=
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812537b3a.36.1798092102727;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812479b3a.36.1798092102170;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:24 +0530
Subject: [PATCH v4 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=8WYplz2YV2QCbsG6xZKs5cOCHD24eEExUaFQhq//1nONkQN8oZuTpRiEJJp8teeI5WdutOiBr
 5zvzzCIqB2EAckpsghxiwJX/NT+ORN+zn0Q2cb1GeWh+JptrDP3lI4U
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: reoBbekqQfCbMpqAXBA60lIYq3RZSWfh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX93UJ4zzeqLTj
 8sfhdzv2gPI/qUULw3mzWCPF+hizXEhd3XoLUfAS0h6u0+i47X4+gRjxv4ZVU3q7EMIoOuH7zyF
 cRsqprIDZuB7sCnLciljxX+t3vXTouo=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cb547 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: reoBbekqQfCbMpqAXBA60lIYq3RZSWfh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX1CFnI9ePHA3D
 naZBnwiD3ubIM5rk4hPGdLsaNwbAmAAbqCy/wtXpj25eEQ4tC4/caKiKTCGoy0hyKaComMed6Pm
 ZtfnkRirIPv9wxHZ1PuoUnceuqZtokLzgYuKfd8wW3U6fLixFAit0zq0IRzLd5hiVLClBy7LgxO
 hhhPaaCuXIAdM+V4iK2GfA8RqJc4Vm4AlM/FjoT8u7iOKSoetcOB3VIm4s1Y+yKlbqzzv6y7HrH
 9RQmZA/3JMTs6hO8tC8kKRJqZXhun8rB5pUeoAbDXV6uILTrxsy7vpqe/h+E+AJLdn2I6oUk9lV
 QhvGaYl6sy/48CNpLG2evDYtYJWCyXcH9481/P2toIjvPDVyEi4kuoxVwUAyK3Mnsgsfhe32BsS
 VXuHnf4wtAdI2Ar05kOjFWnHysm9M+FWbHlgg/CrUTVNIzmokYBLimIn86XuRQA1kUIz3I0iE8s
 KDeaQRXKh5ixGQA8OjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

