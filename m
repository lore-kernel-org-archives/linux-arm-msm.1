Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611436;
	b=WOKr4MKUD9p97LGKd7TCHclAAmT5cmzpcS3gW5332hLtXztX0d6aO6rnTR9trombjpio
	 MiWWOZeLFrJyZynG09Zzt/cGauYkyLtakSMQsbaXa8EGZvQ6bgXvMD0GMVTU3mShwWrHw
	 1I6ez+GIyWm0iiwFISXDne29fbRuSpJ+RpKh8Qdd4sEM8864g1PWuMGC/Fkw4tjifosT3
	 H+1BRb6eLrGr2aHTMV4CQkD6Dx9uWUEgsEBZ6RN2mKz0eXvQHuhltfPLncPoyy7rITPTk
	 luBAHt8pHLp/ZWjIpFdds0MhqM0YWSjj8dg+u93rrUzeoB+/LYhO1eQSYbLs7TEufIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=TD3+658sMk7dZrt7qZb5vqT2Zc79vsXsc3Lk/gxTTLKZdB5EWyXl9z6BfNbBd4cGEQW2
	 lIqgd4Vo9WIH1Ge/3+XNEir3grlYuC1rRmc1btFWo0vckrEPmsBohWAHC2cfgbh946hy8
	 Fn1YFbF6knEfmrmlePYMF1En8NopQP9Q+B7EfasyKW0e0CP6g2JGCw3950hb6zxlK2BDT
	 TMCDQER9+HL1xC8FUQlF7heLSDZetIzGmjJ5TQ3iThD5NLijUXgpqNiD3/O21usPiYyEH
	 /XmTo+uYlkElcnRCjA26Iz2CfbYIFUJDyWhsUQDw24cRbThPoyeeg86Iasouk6l+jfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E317606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E317606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rNdt736531
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr83h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so5022218a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=enMNTUWtEC6hfiL/NXqJi8FZVLh+ClNToc6dKYrdGLs8LR+yA3hwie6oPxQtUREkkV
         ib0sCI8YacoaI40f2Iim6GTNJn4Nt2JUndnZ6iR0rleCL7XvZKj77/PS2e//to+ABVnW
         GQpw1tVK+O0MBiuiksHQxxJjPFkvwtEVUGiYAOdyHZJHYA1skEirCBTzObVW5XDOUM4C
         2IGU5Xpk0tN6REhkBmpYJBhfiMK9zZ9bVAn0RCYhxBSsVMZacploFRtIh/vBeDIiYVoj
         yxN4PV5pP0mioPaOlDdUonSxeONxuqEikGEIwWlTarzxu0bAvk3STCJNomYPfzHp8YCb
         UsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=QpVUzR3xlXXecsGFiwXMct1GkOSg6kDb3M02oqVxf6Nxxi1xbxU3EtnDJXem3pMi75
         fSP2wBrUsH2spglwV71yYlwfSd4rGImqqOcuhl8mv8Ym5MpuIdgnisSvC/ydkz7gAgHH
         mrFIsGKQ9ASOJqrj6aaESluXC1ARy+cv0Kshj+PNMtdJtc1zzi9jvqAlyutWxnasLCE2
         FcrNSgwXXMBHV/GRep7BeMEx78AgSm2TgBCm/TypnNzlGtSSDqZJs1X0+Ek2V5xRDODF
         K2NsQWG+iahETc916drmcdnXXeo3S3DtrqpzDbcxDC+/XRKAXZHJLo5nJeDk9J+Srjyl
         QCKQ==
X-Forwarded-Encrypted: i=1; AL+hErEVbV2aEZPQ6aKQ96D5D8Ndpe1ImLyhaSlgqeRKFvXmazNPGf+ei3C24p+H0Qo7IZIXMINrp5oFsK5ICymD@vger.kernel.org
X-Gm-Message-State: AB4q+uHfFXxM2mp2MMJ2uHLRjDtmdaD5K1GzLVXXz953SJHABVqAIxaY
	gYt+HoIzhC1aILx19MRf32W9mi1e3ONQNdK+cUAVj3ZR6KbsfgV6djSdshqSX8qyER8CEch1uuZ
	PWCWJmSsscx+CfdiJaPFdQC3bSIYfOujdCO9ChSsguaHXqe3ZzvskuL9iBOBtxPTVO6Yw
X-Gm-Gg: AZFdTZcg9i9D8kAYNBVBfZSZp+Q30J5b/Dy2D9hA+Xs2uOXX6TzK5yHIPx1OVb5Wa//
	3xV4k2uWKJX1Ic2qrkXitmhwsQo1JUZveJJ1c9QtT9HpIBGoUy53yyyCp70vGkG7yiQ66sEo+tv
	73h6A6dRkhLvtlXgj/oZwxsCh0TG1BrX/VRXq5rptKBCtGXbjGrJEVXnQrQGpnH6GqQ2+VYYpUz
	roB/sLy+KiaUXj8lHB3DK/vXlySaZIUYImBmwa7qmVCVA2wRH2EA1QbP1hEy0e/CBPnAs9uPXtu
	0wL4X8rZcJwPwFDGI7ulIvjfpn0sH+He/Ge/E5js+jx/drhJsSdZTJk3g25wAoLWE2fHgIgFAX9
	FfYLiBo3oiSJnYpwwWTg7Fr+lV6Wa2V6OX0Fjs6ynHhfCdV0yeKqDrJTUvw04lYC2WL83hxKwMa
	YXb90hUyte2Din57Pw88g=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283305a91.24.1798611434625;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyLJqkK6Z48Vp
 iC6KBw9P54LfW6t7v0b1dW0j6juNjjlX31ThzJ3ynnS6T06LNoghft0WQilMa4yLoVsVGbHt0T6
 1IsDkD6WbZVSbWXqQZaLwIJQZRMXj4s=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1eb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 46RVZFlg-tnQV7pbH85PjhgPv6oY3USv
X-Proofpoint-ORIG-GUID: 46RVZFlg-tnQV7pbH85PjhgPv6oY3USv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+NSY3AvJwryz
 XG+joEQVRZxrWplh2PNqs5dIlCzwpgpiJQmK6h4Xi/kpjCZeQfKDolCPhGl2CQIP49y8BWPzQ1v
 thP+0dBtBdMDq+54RY3r/8giSu2A8gQn55FWo44yZ8X5F5d9rJYMrA4l3u76lV1WKvAZRucCvee
 KiwevgGpUC3OypMppdBy3ZaLtxOv3EJ9voQ1WZR+2rp+LYPBH8kFU7Zkcqhm3yK4G90nsSi6NnS
 b2yjcdtPK//Otl5S3+dLb+UYAmHAQDEQtfA+/mEe3EY+yoCUlCAE3n/q0f88NzsmndLXFt+4GOQ
 Qh1iLwkKsJ9Y6NspJQGkaJ126jsjF+LWnyop6QCdG4U3LXbpAje3KJOEgiQCe3tAN4WPaEke09m
 1iU/S20lrAouQgU5zRbbhZoWZelRoZdWydfTCBAbNKnG1m0tkTsGgw+H5WIkxrRpzEfY4cqkOdQ
 vKHe+lSHd1jZlKvU5Jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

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

