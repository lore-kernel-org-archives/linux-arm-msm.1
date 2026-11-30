Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021834;
	b=aZJIuEZ7RpRfdQ58UH83D9+H/yvDvWDwiikCHUYLgUef0tcWDJJkCiaWDLgJpFo5Yr4G
	 TixKhBvslJFv/tMVFWRt+al/TGyjOorneiXu4NMI5xosOqV+xbxtEoMGIE51jXr009ZhH
	 5qviKpt/Dk34bG56byVu7OLSdZIQGJhIfzJVBcD8Q5ohotGSKa5fBOesUamwCEwfhK4BU
	 d55r3HfFv/Z0mGjeRUHLFrrPWv/UcZDrMy/QD1Z+mSNUKztKVvHLQYLRVdNBa9PxGRdmE
	 2Ie6jRwIej0/OaKKYM/WQ5jVK0qYa+z470Hb4L9M51k/ERU1xW9v/11tDxMhpzd0Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
	b=M2C/n37qvfQvaGmZ1by83FeEMPgZJsgfKB7QiyuILuu37/nIagLHUCFVj/7gmeIowNI/
	 npOPy6k3Ln0mLqYQjC8kaoAnIZ+kfSBRNXRwL2t+NHtvK9nMjYF5HgrT7GdrFbaUD2cPQ
	 5beGRiPAiGn8+eClLZ2ofeJ1FW/GCWBISfa/Zyy+ZyEinY8EjDYaY37RpHrwtJUZZ9SHB
	 s2JL/Rgif8kSTgSfCOdzjvUuk0lGMeg43Y/fcBoNQcoIkcl4rpR70L7NuzCOf54GfuBPN
	 rPwlgDp07UDm5PZrEuNiEhOz4BH9T6VaqMYZh7R4GI9fLNpFgo30VqiomGaGcbKD+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+xswRhu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcGhUp9V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41295606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41295606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+xswRhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcGhUp9V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUqM008252
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=; b=d+xswRhu1HQzrPMW
	NgW5/V3Afbf7cvv6Xpgryt/39RjiGzvwZuwhCNY4QIi4m+p+CC/qM5SO/B23Zt1D
	4NF1pU57WqAPBMk87fEgyGhahHIruV3M6lLkH3SYx6Q/+Y7MNHK9vYBFeQvbXclS
	4ENWOhkp+m+sTa3INszbUWznrh4CDjDwJuAC0DgF8lb/YcgA5Jk9JqhnWpwyN0nK
	uICtDl/IcWHqMo9oM6R9kcnPtNfuu04sUzaDIH202w9KSRP6Kf4hYBlmRqciN91A
	8g1hTj7VVtQX1lYel4wNYUTVxF5yXqDkriNWGO8WvWix2uqKE1VPW7H8Aiz/Kco1
	fsN6Vg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jcxab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:13 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6411775a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021833; x=1796626633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
        b=BcGhUp9VjlbJKUwVT9hvfk5xiRvJjdFXuFFLUXS/5mTQI1lnvDUqXVCv0WwcGhXUxc
         AZsj//jFe7uribdj0NFOS2cPYsmz0+4zQtYVj5ySC56laZEkD5RjFC7PEBSKmpZbLP6B
         WxJlpMrenzCMhRdGiX6MY2YPec4FNigYfk5YqR9aGjZo4i80Z0PLTlXvei5rAlVbTj/M
         oLQGe8Qf3D9iuT7tiWTOERvVFBRijr4qrIo9rbXCqpYgrD9dpbuQ/Y9QJ5acaq/4BvZV
         zdkiGkgsUGDyi3St+H18u6Cv4DHTvC0vUhtlbgi6FQSXl0mVuB7F/1xW0DqFJXJn08+d
         SLgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021833; x=1796626633;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
        b=vr9Rp6mAbHH+hBVSiWBNa0AVuLdYHT3bjVK29+e3HnieulCjQ/trr23Vcs0YpmR0Bn
         j5Eba9av6J+8GvcWIz38NeY62MpYdTZ35AtuY9Lp0VoO3RBIHwnbIfF2pijao1ghOBgb
         2dyaF9/jP+tzGM2tFohjJFuQPCu+pX//RHNaDwk1z2LNd9DGx1pE+5v48vrA7DUVFtv8
         l89ssKeBo7SXK+2br5ABhKMc0M2vat3TwwLqyzJ94QOM+naxk6LhRi/puNjxEqc76AhP
         QvKUCSA45FTBAs7p6nuKNxpoqbOYXKH5KfEkVJNvCrncj6vAMnF/VPhEvV9nn67j2CgM
         TB9Q==
X-Gm-Message-State: APuU4Z++71ANy7kFgX9vEEv9A1Nk1/C87C8RKkQokslsOwY0MTnvTXYf
	4ZftXgBBuMw82gorzru2mN79QSu9UM/5ZQVD5uBUge+ccV++/F+q9sNOISmAQJyD9vozH8mUO8G
	qzrXbu65n9xc+WlG3BHBdS3pV96SiHmYFDd3LgwuDZ2knC7xsrATsu8dFkMivigvp1G9O
X-Gm-Gg: AZFdTZexVYnHUOpfHFn02y7Si7UpLxXfxv+vln8lIafooytqjNOE3//OSEkmQ6eSY//
	CEE9lYrWeMjewizPUbPB5AWMkG3IBOpQAsnTf2CcJBHaCsO9F0QZVuIwqqb8XNwiR+y/I7XRupA
	m2DTI4Z8pZZXDeFMW37rK1GxyjseLocl66LD5Cl3eAP5Z/VHr8ySvINgzcluxT1ans05s8APIBY
	voOqkM4ihrpGAyc1p73LpFS/1ha60hpljMoUSpjnocw5o7KnVtnDmszcPEyuYtRpjFUAFXGTaEr
	ZZkE9cOnrIqQxqCj5E1z3AzlPn0KA87kJcW7YAq6+PJ9ZnVJNHZUbpj5KP2E3CctXZ3NMfrwWFd
	cnJA5BfPf9xaOCop3YwgbplObgEhYOweQ18ubbjJDgYJK2eC8YRkX9wWy5hbUE5nFEMi3flwY81
	cFpDwYaXYATCIzQX6Px2BXxTdD
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr30125485a91.24.1796021832865;
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr30125447a91.24.1796021832364;
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Mon, 30 Nov 2026 14:55:07 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oxyrhGi6sjEYNDggTCYTRMxqlE9iZCVk
X-Proofpoint-GUID: oxyrhGi6sjEYNDggTCYTRMxqlE9iZCVk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX/9bmyuPl/9zQ
 8RKt0UoXDJOsAe2WL+wxen8nU4Wubf8bcBCsvsWOCfdngLbaCiInK6e7et4QBeiuhsK8xddCueq
 iiiA3Tyw+NUJPCrK/Zoz4YXmVY2zZ3tqrNHNgbJn8+RR8VBOb9CdUcelWREsiMYmrS2vc6OK1R9
 46CuaJyg1/23sL1147YeelXe9/9hIEto0IC0/eme8DZ0gm/b5uHaOvbIXJeJkwIUBUxWsq/yEVL
 GW7K5gfGdvkqUuDekTTSg8ByQOSvcfJwM61EbRhoeBlS5yXFRoH5L3WfnRPQRzusFRGEBztZzsc
 9pMerG8AChv8V3uGhQqmUSBqMDvcbHiBSQ+zk2gmIBlPSUf2OPaMEtiMmWHGRI1Rr9Kibr21Fr1
 8Pk2OyehwYT9bt3ralUgStKqmiTeKcs+en1BbiacP9MOetz8cHWYiMT8XKfV2XLLdJquNIf1hnY
 ETkTDyvA6PdKuvdquyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX2Ezc6X/plIT2
 C/XxOq8BR21vne3/66PDatf1T9NP3cT6fJPdS1nAbn0vfMIg06mdSlQJUMIXXr5mNyydGYCNvSe
 4+8D5vROnAGL/ZMcCrf6RkLRue5kQTQ=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d1e49 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 3e4afaa5345f..57fede45e044 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -995,8 +995,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0
