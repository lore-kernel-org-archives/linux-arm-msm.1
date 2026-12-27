Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360308;
	b=qBb2eY7xIRuUrNu142WkfFVcpfDE7JMJfzPeYo49/U60s9llbi3LTcYPjTTVKrCWSEuK
	 c8wBpsEYkrxOmkTIw0Dj8XHsCRYCUSnsTQFNu9F0zUcSORYKnVzvm6rKWkpOq3oCgcPgE
	 zktaMZ+iYIyP4SVvbT5538LII6ZI6sjbEfTLbTgDHAc+mp9GZFavBOhWExaSuD9RZICu/
	 vhMJ9VAiAdGwX90qE1V9Fazi2Wy8yqJTR30jA5XQ/IJv2ePPIULzKbau+jJ0NcNBy6JRm
	 WExVTRx4MaCHexnqwb2mRXhS/xuRCcUe4trgwhNPEXTuoa1xhrR1q+HDgWJ8Z1W5+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
	b=csdK4ODqCpVYgSJ65eShjGdsTuy3lTTqkzE4JRWURXbXG/GJZzj1cCtlyBwBW/mW0yx8
	 4NS77iFX/r9n2fXc3C1+TLP4mAR1qIjBOZmXrhW0Azbqi2/Uo5m/ql/5mh6Jy/MFGkVHb
	 0x08NR0qaWQWWgtOEL6HzhwLI+BH8Zw32htUXzDdB40H0+IX+QMxgK6uLWJdHy9VlyiSg
	 Wu4PGGZ+/cR8ef0v7i9HyJoi7Rn0V/MYqwHghuebIligcCrCkPx8MPoTI77AbdXl2rmqb
	 96kq0kLq23ymH+rNFct7NSwJGHKxb7TcWMnPwWTk/zfgMKUI1nVJruPF1kY8w/8fQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6AD606A32E
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6AD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wlUG1559251
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=gY4avGlVamyRAL+7
	L+J7dHEKBGeU1uIxnoano7km2wabhgSG+JdE5u5C3kWJNvqPRa3DFQLCCqx1uNws
	6mTitlksqeUOfXu17jzL3H41983MfZp96riu8RfvO+tW5AEjo9UgmFEsWtwYXNhW
	oHnw2bdqAvFUX5SrnIygXBlhna/M2Ntg9Vv3fnB1az7j2ezLfKxBUq8i1jI8F7bR
	dOGX/F2IAE7uvGlZKnLVtwJJY1P2FUqGYzmLxwn5vIWlOTBSwMxUh6J4TcDMI/aB
	JBaxWPXwFoQknkRXNM/CIp2nmrZj/E5gsPoIvnizr/BUvKiE0j7LbaplhJMSUZUS
	2f0keA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns25fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9534bc86563so486074385a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360307; x=1798965107; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=bIC30htvdlCR+Y5m3mGj40y1pp9CkQqxJ4DjiBHbBHTp77JV5yJduJfSUmB9vE+Law
         OfotN/aHvGGuT6IBKckv6S9JBvDTZ/Z7AED4haqvfPspRf+4EvCoQFcCBaR5f1d55h+c
         +6wuofOFLY4H287iIgQJnX1iDzAAM9VxTgG60g/UY/59EIU8CmUvsw+vUyTaV0r3yXu/
         A4DxLFL1qeRXNexJeSPP2/Mm/TAQnPLCGcYHlUs0KVR0otUPUrsevzrp/jJFpA3pTjgP
         u3zDOhNczhjNzgaP3x7TLLm1MKM/5VbZrZn9ZdKZ10e0rCuogd7E8ThVg3c2IbJ4z95O
         modw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360307; x=1798965107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=ZJdVHlbXJ8WFYglq+S8g2oOLJ2kSZ5ODpkG8xqfUnti/X/ZnyxtzbUVZIStw72lbnC
         7TCS6hAsEMPDG3qKG19vb3VcevdNslbHzRNVohwmScqFaoUYdBvTqfKbHNlOKeTK3cwj
         FDgujhwXXbFzCICUTy8O0fMObq1CgXiIcx/BB6QmPhnrRYUKumodnH5BASq7BlyIOhbL
         FiT82ZAEeO6SrBwFltFAzJy/Ku3wi86W9Ys0Z+uKAh6pAJPiA9aCcQwAzymuJT53KYuC
         sAFO2CRPkMZ8eic8lNeHEScja1IqaDh6Ig0ldhq81HgBhKgRZH3eTeYVR9kn5bVCXT9q
         a+Iw==
X-Forwarded-Encrypted: i=1; AL+hErE9LJptaCm/L7bXQj1vl/nUMD96+hfKkyI3f/dJo7+Hc8TG9e+wP0AvT2vO8sS7Qq8pkBgml4kjKgQiKgDe@vger.kernel.org
X-Gm-Message-State: AB4q+uEqIKljugsruyk0E3KpXHAq5vutYMs0FB/w3hDMtUyGgVhJGLGt
	Q8GdyrUdXmVlAoV7ZrC1mvbDjGiRWJRY+JswL1vGaod1zcKy+k6T3NeER6A9MMcqzxlqQBWPpQF
	K21nhA0BahnYc0S2ZPLrfFyND5NAz5lVV8W+UWWUZuhrsWLRMhqV76rTZSBBjZjI67sP3
X-Gm-Gg: AZFdTZdrC7V3Qb73lHKTssn/e39FWdpuZl+wJHYcnUVvfaYucU9PPNWhs6WqAWms4S2
	9Z+2a4Pqc+vCMF2bojFYomsD6LzEIfw/gLNBxsEtrXFRfQK2vGMw5VVazboE9kUJ3uBDzH/2/gD
	H0LqLpsN2G5MSuAd46E12jkXQ4Di0RZtOSHeH1MwzwvWV4Yi67Cof/OTWuwGZ2SdhrrnAdaHTpm
	0JuMxAVsyqMxF0sJsbAsN0kzTdYswB1yneHP+HfqcryKc8fXdKN4wiM0ZRGZrSzsZTSgkiVGA6V
	h5mN33Vqc505CCPJ2i/gYm84/dXdbZBfh6PNxNxUkXpvd0d+/0ZcwRWtnelxNc3jsyiH18YZNJR
	XO2qUcqo4hF9CP6w2roDdsn5xmcEkYM/htzbuTxF8P4sLR3HzoJWGR1TISbV9725QvLM0NArnPx
	K4QaxPXSnMUoIlzOpJo7DxUymHoIW65PXvgf4RTi4re18/hXeWoY65CBRCnYAXil7BEjV2rbN2
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095071985a.1.1798360306602;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095069685a.1.1798360306117;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:20 +0200
Subject: [PATCH v3 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261227-sdm845-slpi-v3-2-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YWgcI0nghwSxkPGO/3G40g1FH3XJ13FMFoGL9/Qtujw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzes1BK6t4dXYOXZmNE2rz5E3NwEMCV4fhP3
 efVHfJHQ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3gAKCRCLPIo+Aiko
 1dWhCACF53fWqTAFoU7+EyCuDBAFIq0aMVn0kuSZPaOqvIikEI22tVAN/NWdffw1uYoCBtTOrAn
 1F2oK75I2JSftbCuF7eGkWakry9YyW4WQGFLO1Q7TLJ2UsNZkQynFRj7tX4y9IGsH9CkR6j8/Se
 sLLffVNnSU/GSMrduEseUIC3QHAb2S4VVluFf0sxbyeVV0Em8YhGpgkxh1pnqTavOyQfK0etI4N
 23JrfM8Y+rsxIR1lM2nz3TZnrj6XDkWw57MjRnjT5cKVSY7lzl5QBD0CSp0KRHsxv3/E6D6O1YO
 JeAfqjIwemEnVb0u6liZZw5CLOV6Zmpy2JmrToOa4gMD68PI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+iJCASGcgRa9
 tiW9fESjnWAw3WAJW1KI6zAvP8nBX6yi2pnG9ro6MWIY0iw/4YzE3JfU68Ky86M6ytdidDJxjzJ
 cqjW3j0apgUeZbK6ycUE9tVzvkEoSLs=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b30ccf3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: -W0ogeckkIXU577Bj-ZpcxCivCmmsGzX
X-Proofpoint-ORIG-GUID: -W0ogeckkIXU577Bj-ZpcxCivCmmsGzX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX3GuCDCuj070c
 MOhJyOh/ipsezKkqRiBvThgigTrLxxmxTCgyvv5crC55aXonsGVt9+EzjPmHMvX527hrL2gUjbP
 cKTItmzeS+uHRIax6JiMD9CJe0iYBBCgYUKt7TxUzq1p1w0e6582H9+CW4cB54hwlHElsWYWQrg
 4anltzf5ckAX7rFbP8Bp289IcCUQSRCrkqzIuF+9QK9WLTbroE7F7+XaG10TUJw/KNbxXlugBTz
 MopjP39IFKVIgiX6ILGMSStZCB6zOSyuvSK6EvJdR8A6iIftnzBlmLmFB6tM6MTcC3gdJvJOER9
 YHvk6eAxU+2FRcbNSRUmfu8CdLSUQJbOfs/mmko8xFuf5+H6MNQJAbaWFOiu+UBsWPL6jQAl64m
 pEN9YSbrEk8lOZHj3F2Tx5PWNt0RcR2DZ/Y77iM2eQbFwEamV1BBSWNJm1c4kiv/HoWEpFYSbm2
 VvBA3sao3uUd4L9upTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

