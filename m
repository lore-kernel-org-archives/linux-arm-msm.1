Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314928;
	b=Kk1KSAqQytbKaUfvN1veAdPq0SmvzjGf0KNYLs5mQGpVu4tvBcXPEYKZTTOq5spaElv1
	 W14SJ3B1dlqmhAcGsdmBCstIeNCAZAWtfe/5hHsCilBW+ZRsEAxssPNgjkKHEyjH49F8N
	 9AhXKMsn7qWRBmEIF7N7C2MgT4Gh5DT5RsrAEwh8xwy/U/u7GHgKJDbIvOKKhuJ3fXWoa
	 a3jzEd/9oZc37MQRBcuHGOvxw0feK5xRcZZmuoZuc+jc3Xqla/4+OOyRCMZ7k73rkknX+
	 n32sYHKcwOi05IfhZBjR9i24+rHAXQsMITRk7XonHeLf344BclHmjMJPsBeWQZGWSIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aZ9+PNEdUb6vmizzugCP9i+KxWQpiqWZKg3PewR2okY=;
	b=tOnTDooEMkRjLix5E433hCS9HRZnoRvp5efp5fH0T0u+Qeytu3llrGfAD9GNxgHB7FoA
	 9WgfviMOHEbtnrnvADo4KuPEg/L9F+pHY5eKc9RtUZql9GORNeIKgpu0hfk4To0Wvs1Rr
	 oZiyJIxVDWmkOQ4amy3qLorshenRzbnCiAGoQe9/5WkooDT1fPgx96s20KcCm93CDJpgO
	 iAy8e8gXG1XEBwuwwXOefUINhkfLnPliWFEalgzySDc+8uBk9cozgGL4/KoGjUaHOhq0l
	 NcHGCbHp3vhgAymaLL6pGSWHL4POWiSUzxa8hxMiNTbettiDUHBB7ZsqGgv3ucWOV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oc4UOnst;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT0Kba88;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E61606A685
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E61606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oc4UOnst;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT0Kba88
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJhr165206
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aZ9+PNEdUb6vmizzugCP9i+KxWQpiqWZKg3PewR2okY=; b=Oc4UOnstSy49lxMl
	ibDUKFOqcTp+r/jh0bCVq01BxeD3vrzDIq+PazqNx/X2zXVSWVLYTdj6j+7Q45ud
	W5JgobW/0mrY+eHq70Q80NBqMl2+q2T+LgJbmKyYPThnQOltrY9HH9vVFLc3+UrP
	3zYc4HLWl8sSg7ZDxrk9SjMxOH3PjxJ4oJv4JaL2NvirjhDm/9hkAL9Z1ti3/RDX
	LYAh1G/OMm2t327OzISIhwiThGNJE/YFpWt5oDVOyEzdgmyNVVPrWQTQnLueT5Gq
	40b7/qthkkCfwqh/NlzGFnxZPBwP7m0bMru+CnfnytMpBycV4Pq2yzwYWynPzi6s
	VqOQIg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a8gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:22:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so10388b3a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314926; x=1796919726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZ9+PNEdUb6vmizzugCP9i+KxWQpiqWZKg3PewR2okY=;
        b=MT0Kba88Kv3f7UTylI0M+CRoUDsAmHTvAVLkkGHMJy1y6Fo8zIRHOiIHGqIQVRnfJ/
         lB3k7Bj1otv5Bef3fydgeuEwRMutIW4bQsa7Z529oxAqdtX5PEDMkPCxPyLiMWVB+1sK
         axvKlaMhIePTNYLo/hwNy6vLOn3JpT6Yq5yu2sM4BjGZiG6PRoyt4IT1nKTD6s9vqGiT
         furID2OCLfl0iSjfcOpoEgXswzzze9C7YcOZOeKh2Crln8QCIBVjGHJrsWj29rxaxEaq
         bVV2vOjlTAGn8cpljzioacuyxRp4cmCJsgxMjuugRhgIz6GvbThTKIaRSuzrzUvq5Aj9
         9oYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314926; x=1796919726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZ9+PNEdUb6vmizzugCP9i+KxWQpiqWZKg3PewR2okY=;
        b=c7dv9l3/Mmow5i1Je+J9uhHgRYeFurPFAh/8zmt7LWBlVrnh0DvA92bhJmsaHD3/ER
         r/ojuIZAVvq+N8/cVrqRvv1lFzwxBro1oNl69kc8WLgO5Mn7PJkhtxfwg45bM7OPz+xi
         fS23IysnQ7pJaTFG6HsodZZy9zERoPolaOnZjMpUBggyuE/blmlHvPjehHPOS74l4QXu
         R+ZQIkjXEYyonDu3A1xjOkgcewsbTJGjUEktd6ORBqro6rCXcqsGuw0E8Ua46A4/G273
         dqlTD0Gj6rcHbIETCnTN7ofpIRb1nxlJhFaT92FzjLTuvz/QULe0poUZ6gDksyZiVnyW
         i75g==
X-Gm-Message-State: APuU4Z+kAjs8ySvW9Io1llTMwX8vWt/Ytbgdn/ex8ziXrI3Fy95dTRzR
	XSO93fdLnv/mVW5c0LhzzjWENXFglwFJIrwlSE3ULP6i1lGmnPGUss9M2rRWXqaODke50VeVxr+
	440iUlSoPa6Tikh0ACHZKHHCtM4+3v3mUyMpAHn2iHJQ+7z4n9IKxMHgvoB23vn8BluMG
X-Gm-Gg: AZFdTZccViizBTaS0c3DyQEa2srdXnPCsSVYBusRVGFwT7e0aE5NyZ4voV5AyP2Q2i4
	EtmKj9QytJdeuw5M7g9u+7Js0KirxacUZhtXPqBpA0uQBJ6q7yg/WpwlBvNYSaZJvgVg5O5J0Ra
	8MQpsPv5hxHzdfnXHPfCud00XY/n2Ex/mfNeYCzgYdSC2qnpbPQ5EUibddSyfHHqEWSYOQ610Nz
	sOGzGolzyEJXL6eIpXD+XnH+7+UIe8Z/SUve9DaH/dC8rhWYys+hkG26kNgZ9fpsSAYaqe1dR4Y
	wRKqoGvRKIxBUzNbpCGFJbrP73kZNZBkvOS2HorJ8cBCVUhAJ1n48sLl0gXF0ljcR5+3GFrVuSb
	p7HtTnzL7zMDDsnMP6HKC5+NMkT+NDyUuUHhqzK/2pTRRKJp2VYW9sV9ScnWoEXgcnTMODBIxx9
	IfTJTN
X-Received: by 2002:a05:6a00:1797:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8c87d223104mr42286043b3a.50.1796314926368;
        Thu, 03 Dec 2026 08:22:06 -0800 (PST)
X-Received: by 2002:a05:6a00:1797:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8c87d223104mr42286004b3a.50.1796314925749;
        Thu, 03 Dec 2026 08:22:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:51:50 +0530
Subject: [PATCH v5 2/2] media: qcom: camss: Add Glymur-specific resources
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
Message-Id: <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
In-Reply-To: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=3141;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=X0plOvYfmIOXw9NttqkhQkSrv6Q/Nvkv84U9ehGCKys=;
 b=ocxqF8YnJfw3M19E2hlBX+U/2rruxNDylw4j9AA3CQ9hN1I7WoyIyaaAnJCtwf5w33VgSRrJl
 EEv1Z5RIYzxDGHIhGJxOWh4Ecc4odgr06G2Ql/YO3kBNxQi6GDQm+5W
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11972f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=8MM0wU1DsGfjyorew1YA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 99oy2GPj3ggAauS1657psLhWvKY0o5sl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXykwcSgWQzBID
 xJR3RwBr4eYaiDn2+3W/IMF4g3oSS2b1aX2IQ89ShrPV2EFHZJeeQOaIMIjJ+Btm50WZfmFpaTU
 +ocX0Dy34cPs+solBXIQnua8ZWgeblroKr9F06A/dpYb9AzZuZBk+Tb94+UvBtGENv7wrnNH4JH
 Vhclfppft2JC5Ryh2K5O3IeVRfJ6irC/kU0teNEedGBHOOxIGSdMCPmgKnne/fZj7pP1mZSeOmy
 SxFDsdVBzYY3Cb+2cxnzvEI+6F2eDHQ39hofWn9URehfbM87yfbKzXzQtx0lKLuELgnlG+LUCAZ
 d+NZgiwg3NkzqniXYHesUCnNfaNHQ5yId/gT9E+BnUK6X9YrzqisJWAu1yJsvzImh2EC03p+ZLh
 e69K6CMR5XU/S2AbSKuSB3CdW9yz2zO9gWA/ISLSuJBoiawFJNfAUzsaAxVVfHtIROBJFHyGtUp
 C0yxeoi1220cLwkPriw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX4tv2QAWuBf5r
 EGwflKmwSU8RztzjVBS4nn4lHiyIE41weal763K06qMWksfkq9rJ8DKfVdTESVsKI/INeZp9b7I
 F6VOUMIvGrS5wwZnbJj57kF8mFVRRE4=
X-Proofpoint-GUID: 99oy2GPj3ggAauS1657psLhWvKY0o5sl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030065

Glymur has three CSIPHY instances while X1E80100 has four. Reusing the
X1E80100 CSIPHY resources also exposes CSIPHY2, which is not present on
Glymur.

Add Glymur-specific CSIPHY resources for the three available PHYs while
continuing to reuse the common X1E80100 CAMSS resources.

Fixes: 09d6c30d3fae ("media: qcom: camss: Add Glymur compatible")
Tested-by: Jesse Casco <jesse.casco@gmail.com> # Asus Zenbook A16
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..189f4bada15a0c0ae49ce2b39b10268369e1c824 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4529,6 +4529,13 @@ static const struct resources_icc icc_res_sa8775p[] = {
 	},
 };
 
+static const struct camss_subdev_resources csiphy_res_glymur[] = {
+	/* CSIPHY0 CSIPHY1 CSIPHY4 */
+	{ CAMSS_CSIPHY_RES_PHY_API(0, &csiphy_formats_sdm845), },
+	{ CAMSS_CSIPHY_RES_PHY_API(1, &csiphy_formats_sdm845), },
+	{ CAMSS_CSIPHY_RES_PHY_API(4, &csiphy_formats_sdm845), },
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6167,6 +6174,22 @@ static void camss_remove(struct platform_device *pdev)
 	camss_genpd_cleanup(camss);
 }
 
+static const struct camss_resources glymur_resources = {
+	.version = CAMSS_X1E80100,
+	.pd_name = "top",
+	.csiphy_res = csiphy_res_glymur,
+	.tpg_res = tpg_res_x1e80100,
+	.csid_res = csid_res_x1e80100,
+	.vfe_res = vfe_res_x1e80100,
+	.csid_wrapper_res = &csid_wrapper_res_x1e80100,
+	.icc_res = icc_res_x1e80100,
+	.icc_path_num = ARRAY_SIZE(icc_res_x1e80100),
+	.csiphy_num = ARRAY_SIZE(csiphy_res_glymur),
+	.tpg_num = ARRAY_SIZE(tpg_res_x1e80100),
+	.csid_num = ARRAY_SIZE(csid_res_x1e80100),
+	.vfe_num = ARRAY_SIZE(vfe_res_x1e80100),
+};
+
 static const struct camss_resources kaanapali_resources = {
 	.version = CAMSS_KAANAPALI,
 	.pd_name = "top",
@@ -6436,6 +6459,7 @@ static const struct camss_resources x1p42100_resources = {
 };
 
 static const struct of_device_id camss_dt_match[] = {
+	{ .compatible = "qcom,glymur-camss", .data = &glymur_resources },
 	{ .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
 	{ .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
 	{ .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
@@ -6456,7 +6480,6 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
 	{ .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
 	{ .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
-	{ .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
 	{ }
 };
 

-- 
2.34.1

