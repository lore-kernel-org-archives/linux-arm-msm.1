Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986511;
	b=nQHpqzscY/ec9RjKbwDXcTZBp6kboucBfvjmNAVYt6ZRE0cpUVt3k2jkkvouUoOvYwWR
	 fTlKGVCfYofS8XUOlq7/L+k8G492SdPUTitMmYUd4lD+kJ/rjyF6puk23EcLd8/2J8gS+
	 3+Y9MDt2CHCaNiDIbI2njhEBoqo1rUF94DuqTNjN3bkVqvkd+DS7XPPO0EeGhHCiSAif1
	 MVR/iQ4I2y6Agm4qYI08RSsy96M7SHrYRJuE54/J2pfwjmMPymIBGvDm7q0Rp19fYxn4H
	 1KlARApopvJOfaexCzIDij/s6yRZmzu4vfkqchSyR7bY0BIMdcIFTZU5yQxQdux5Akg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
	b=AtS7CfoCC77upaK3V8nY1cnQ3O94ZJyf1rtw2xquafqMeDY4+Wme9NWksgKz4mZkkpCn
	 Ig8ke3Tx7Y+M6n3nhxFg9fsEU1p9tj+mpoJk5AMJEuSnPpc0G9eilqBfTL97PF96VZAQJ
	 50bkYwtU7R1bKVkouxQzhZpjw+0LhoquMtNa3JtA4kM7QjPh6vEaq6VSc0tnLnPlXPoqq
	 Q+JhF+8dUd5xtYAHGWP2aR3ilzJiRoCV4yOrYNrsbBpAksXOvrha4jPyo6o4J6TkdGUHe
	 pqm8CU2AXmF3g/bPLlM77CHIpo03SgamQhfa42DH6G/R/uEKNtxdy2edKGvV3Bu508Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l0n/TnVK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4S9yEZP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90622606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90622606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0n/TnVK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4S9yEZP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEKQ3115273
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=; b=l0n/TnVKNPKf5qy3
	GW97wapqSdV/1PF293tIneBP+kWB6BSFsS4m6ZNOsuKDWqMhcMGNadjLqDTDwBYS
	l6YTszj3plY1ZAuV2o8UM2kpgCayEX2X3xHKY8rwlHemw1Zln1CCao2Rrkc/ARb+
	RywPimxfOC1oyXxplUD7hCd+SBhA/CMPVTk6tRPPX4+92KjmixUWt0kKpYwwkolp
	khhElN9pUk80hwcGiHCO7EMLp6CNhXFqK53MlRSuhCSwZK9jhnItYXUChoHI33Op
	1tbrNZv6k+BSGyYWRlGhkrOON5ht3kn8EuabUIxJWUeUh8uvMpG8KJCZQPvbCSmW
	TOC5gQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so803835a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986509; x=1797591309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=R4S9yEZPdc67kICRS5nTK5kKvKZ6OX6WSkVr9MDpv2zUaeCsx/6iBZ1+H9pwoPXA4T
         6XsOYtCu2XyKk0/n4t4MSqpJlE3qNVo8wazsFQh1IlS3Yvrq1rIGty77YMD9NF/A+z1k
         ho2Kwh+F4ISlInXOst61YNFkufr3jpQWr4Xxj1M676ckiKkDd/sSx4t6Xu8Xoh5xbaX4
         JEcceADj8hW0Qhh2JDloDKkzYYtzcsqUEyo86pFR2ktEAqL4G78aTsz8QATYR3CbR9xG
         QGnEtDKdw4871gQ4ac7dlOdIFbXdSiokZGONeYwiVhXFlwrJgPL9dZjC63BdwNVI1YY1
         Z7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986509; x=1797591309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=gc9oWMWWULYNhx0C2uxhct5uxusGIdEvCw2OHh8/fQBI8hyP6qnUSr2oaGNYmxCaLe
         8hyJbVnaISIg+ID0yD4TtSG339jgP09Jv/JCp+tTTsr+IDhibvL0gSdifXaWxtmJ0fMr
         pUftjH8y8oL1gUfkwInz5esMA7SCpDPNFHyUVgYHleA2WgHV5R7Im3dYjLoiLhb/3PSi
         TYAAsSA0H3NfJdZSkdJnCfo6aNgk3z2p4UFypnZ2ryGy/YY3WaObgRQTt8OaUCRK+M//
         YGNZgIVA3EmPqAh2/5WgP4dEg9Y2kOUy09dB/TULNewKBe6Ubhyh8uRcpmmSXAPstgeK
         w/lw==
X-Forwarded-Encrypted: i=1; AL+hErHD37MfJhftveI+yOXL3eBNKe1thqmm/dmEs6AjW8pVneaDGWHQpI6eS8gdamkdlSasG2SauEGIhSBQ2oIp@vger.kernel.org
X-Gm-Message-State: AB4q+uF+JGZnMVlUqJIf64uLUNj8TE/N3jiU/XdcYWoTKoNtmHZn7U9T
	9Hds2V7px8rEoOpyM+C506Dd/vdikjq0tcwyqlA6wcWh8qscd/hJASx5QE06EKXq/+sHR7T2dZP
	mILBcMauUHRAtbxzhDJAE6XGOZEFYBXcVrhKWcZmi5D0E76ZbmVX/S4Lp/qa4VqZ1+jYl
X-Gm-Gg: AZFdTZeaSBnI4s9MhZORF6XzqwRhTjvxFTaun52bPffeG/83OMDnau/2p6OiUdC9DFZ
	pFNSkPZi1FT8ZuWx39s8JDnDa3bOxj9D/Bxoogg/iBW4hrwe2XeTZSVSFGY8Qykm4wUg3DXuDcK
	fUn+6Zri9nNHsfwfeMmch6gM1uvM3yKIK9z3YePWrCccyOHi+bJmE/5ZnIAC6grTJxlw/A8i74j
	fzLTt/lhAl5fqz+Pa+wfzfVy+66G8zxz2EgIa0gXdiGB2NJVaG73nSXXAL1gUcmOKfwoehRR6xW
	QZeVjekjyhK8nH36tVe0sZA+Wg3CnWKpyXBWVS+zRowbrcvNsFqyCzfwj89zbHOzrJKsFKCkoAP
	ZMzzaU1MSlneR773p1HjZY+OpvApIUGJ66go8ZDwTgwskiqBEjixlmGSh/VRDTtzBE1G4xTCAps
	o=
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807667a91.2.1796986508671;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807636a91.2.1796986508175;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:55:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:52 +0530
Subject: [PATCH v5 08/10] drm/msm/dp: Add support for DP controllers on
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
Message-Id: <20261211-nord-drv-dt-v5-8-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=js/42ZM5TRuRKh+ceK/4EKZGO3ocdGrqDlM65lvykyM=;
 b=HvGfNxWs6zCb2vm+hPjDoZ+CBHXTgsv1A8tXRr387+sfkn/1mUSFUvg1NFjBD4+15/qyy5ham
 gzp9vE3Kbx4CQhpIqkycnbXhirMjqO/GPjBvYPBKsFOZB93pCTRcKH2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8H3xmt2jSiQn
 7ciqdOEuMjUfzbvtMOlaXgzXw3FTB5vrHjM4sl9rY01QLuRNGSPcEus4PZNn9PKwypE97fReQZg
 v70hYw/dztGEfJLwfeUbrhDV7DDxIpOFUAigHVPGtCSt3lUYUtslUj//s192B+NsHmqzbkr2cvJ
 Dsr69nApoA7+mUDGxyG4ShPIqiXHjcRAjaXwzBkytmX7BuXi7KUBZmkcmy4BaU3b42kkxPQQwot
 Oh5kMUa8jEybfsSxZksmuYpn5KHxsJbKGPiham98NRxhZJaDOOsSGgCFEfvFT6sYQVJG63NhCrT
 ARS/iwGX9yhnNOQWm5qHKsiS5Up/6X/l3aUzMCCvJAelfwFvHrD5XzXw5QvLXN+G/vxEqg4RlJF
 0rvdaKqoXsM2lTqzqgS3JvtZc2cIAHx5jURedHHWObsXij53nO6IGRe+ARqrNv0VzhRWzXgBrAT
 sJY5ZU/mUSZWbpbM4gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXz9G9Cm2K2WOx
 fm5BwHoFkqsUnIA7iuUemFDmoUc5AlUP3NGwgDcQCDyqeo/WmwvyguelmdQtqwJcA+wk2zKDKy8
 7nzO4s9rVXOt3iPiic2uW0Yt59nJWOE=
X-Proofpoint-ORIG-GUID: 8E54k05oHdsEhP9VWkpkRbjlM_vRXpzh
X-Proofpoint-GUID: 8E54k05oHdsEhP9VWkpkRbjlM_vRXpzh
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd68d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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
index bc646d172abe..1f4ff0a986e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -104,6 +104,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

