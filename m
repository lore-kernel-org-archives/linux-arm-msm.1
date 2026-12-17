Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536746;
	b=FQAgPVG51IarLPRvPwLIOp1FmG1kSjVwgm6MczK+DmiaZYB9g3Jj9IBfoed9alhYAk2q
	 1VsE3Z6VFLNyqoMGzn7AhyhE5s4ychQaJWXPOfPEp5Y8v5hzKbWBh2BpT4eCXbF4aX6H5
	 7YK5Rg/1oG4BzEG1I5ZnhdUS3OJRh8GivkfFoQm+kLgE/M3xZSSXCE0SItaSsnlBdP47l
	 /irW523MAcg0A8zYWsrhb5wIxFaqb/Dc8sn6BtavYEIM87DVkps1dQX1mWHJEk3LqR2LG
	 tXMUMakBVkrjk8mFdI5DD8RjK6D5ErORPEo1H4sY1dG4GJ/3NI+5zr0qkE8GbTO+lrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
	b=5enMoeB6o5harHDWj5VSTn+dI9ri0ygQ2WYxMMXNei83WivHgON47x04U96gP5Nj+W2j
	 IFX/FKt/0E6G5fRqIimMhndrq1DFrtJa2jaVIhh6X74tpX7uxr2bPr4TRuqH54K7oLNbK
	 bvmP2bR22nhRaEFmULycZdkKwcp/HMVu8kam3p2oRAGfVDodsXxTq+j1uSYPV04oMv30y
	 IhOqcfO5/FBO1h4rdYWyi9dpAWpDUuO44r1cCJubZy5XFtarG8bY8Nelmwak/i2o6OIzW
	 Stnk62H7cP7Igl/u5wHuC68xKMXVSR/jlyeKCAype2tWO54FbXoxDAO92TunFEDFM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhHfid8U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D746606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D746606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhHfid8U
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJalg41236818
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=; b=ZGBKk4eIixmCU7Av
	HPPOSuWPIQn/MidgBX9xoC3VtyZAWjqjp2jsFrV9DgRdtUD555SesBY72wO/i6vy
	lCA/ffMLpeOpcA+tyVAIzobq74cq0KR43luZYkaIqhZKKITq/K0ezl42X1WmQeKY
	DKtM4voibxF4Denw+xrq37ytZX/lrr+t0cvhhCw10KVC43KcvOt3ezPafyC8OEjI
	Cc4uOEn/rRrg2wsNaEiF0p9MAjAQ+S246Q+G2VIzCxo442PnVFxBJ+RY6q36iYo+
	iyn5jPGeS5Y57ObzarNxeWfaXvLK2ku8BbSOrWz6YXCwJwXVX8HiURY61LytL56V
	b3dEeg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s28b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so255366285a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536743; x=1798141543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=AhHfid8UaGZ5pJIcdL1LdiwvZnGpx3aLfGv0knIXxH7TSsbXBgwU6lmxAx662D0F6n
         HsQhWR5EekHtqt7/+KwWa+DZF/km4JI4Yzl7iaUvC7qGcV7ByMJKQ3hjBQgHiexnb1C3
         plIle0KWLBgWsAmV+ZkTs2cEHKfyP5/c/hVZabZy0H457GtHDmOFEZmGuGEfoCOwzgKt
         cUzHRbvQE8GdvQBTT8jyrNhYYH5DolzI8Se7d5Va9C9+SFDLspATYUyDfurlpiSHZ6qh
         y9UeoxqhArnvyuh6tUhuBDvOMvOEXbDSHUeMTpdaJiXlHvhG4U26G9gH2uDsTNroIGxU
         zUEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536743; x=1798141543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=eTcmCo/syaK25zlb/iBhYGmpygo+7WtqWe+HH5FBvSBPWJSaytqMCyh30wUnxmzQ2R
         lKGWGzMXMBZ7pNprzxx5UiAnFH4cxsvGS/eKfTQtt7f8IqhQJeXVJiCqVRVdd4XCg64z
         1ZUlHIeQNNv3RapafQhKfvWKRs/FJd8ifmJXTXujqc+TA+stVA8RLIXbKdTmcI/x1L69
         SmtnVmVHj0DMIgy8qo9lG4jbPBNNyAZlijM3U52PsyTjxC6z+gcs0hDF3tAYEAPh202p
         MnrynhfM1ulCV3907uLnS4xHxn/mV6ynjQrJ+kzl62SogZuTPjx+KSD5BD8pC1eDAZDY
         gKBw==
X-Forwarded-Encrypted: i=1; AL+hErEputiVvmFTnlXIDoM0Sw0XCp6yZ9wsHu1oqNiBqMtwiMhgcNka3Ib9+8PNvBZI+E7RK+uX2qkF7efeVzNT@vger.kernel.org
X-Gm-Message-State: AB4q+uFvEKobftgZs96FnLtooJ0tWlURlGkw6QMwde8Dbk/OXeR72HCc
	avjZql32S09pz2dbr/hs/Eh5Bl6vHCO9fba/xkKmVYIh7WE7rcgoIxeE6WjuWDy0vOr2qwhgX3d
	wOuwBbdwOBceoo55D7tLdZ/QNxqD5BrZABzci3HuWMBCNpI3OSFeJCpRf3f6egZVtj3G6
X-Gm-Gg: AZFdTZcKODMHZQIahBhcHdT31V/TYOD9A6UKWdPLNgzgSUOA/dyHg7xseqZgDNIELod
	r9FWkEMJNcg6vR3Q9GR4G2XYvMnth/zw828ed7qrsF30wFH2o94w/tJ0yFfo+Jbm2SV1Fv8lp3C
	DTjEr5NKkincvR7y+BXMxXV20vbiAmMDR/l3HD1zpqcoFkphWOE6dDyUuTAejarVqdsCR8S0lQd
	LsxQbcV9vKzumjPXUV6vkTCe6KprzUDnO2REH1VLUj+gqIVkeV+qQ5Mds1qTa6uwvWMiFQLshze
	IFYOkbTPP81mAXkke3UIX6aWH59GEoNIhwwahOtmCHusS1YXsVApyjd5P7/0rDVmtshjIpUF9fc
	CMPzbBWGpqbDhfjtIxFtvdfg3qWDnj5Q4jCOAlpRYJooWDr294WXSwupPLmaLfHwZmInfYjaNa9
	qHcCUVT+ULyc4tQCRFPva3oOczHFzUSuInge3hv/D19Jzy4YZ6LuwfgfGjlAk1FrQcN3dOi541
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378414185a.52.1797536743383;
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378409385a.52.1797536742890;
        Thu, 17 Dec 2026 11:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:30 +0200
Subject: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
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
Message-Id: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dcVZ1dxFnHeREUHTdDMi9qwpf5NPTonHHTh5uSai3k4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvenqg21FV2mtETgrYkCe4MRmu4lFTMS/gLJ
 wye1ob3TSWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1bc4CACBZkREWAlP9h4Y8cbiQ/4O1bSbFXK8nc/W7rPiuOnI4SEJrJV4qQuP7g00h2oNTOy42hD
 E/sR1TANxR+9PaioIaJd4sYmEatLZnk/2yGwVlY0pSRjgCaihoudNw+jyMmxx27lSQFC2X4IYtt
 CdQpPT7XwT7ZPnIGXrQuykUUDvgLw/k6vvH//3hDyg8tlSfm6jNUtUwBcDgTInxRIZwg2z2iOYM
 PD1P9hsuRxKPA8x9Q5f3YQ77Ssu25ewtJPIzxGKgz27dvLkw65P5cipkNSEGO3auGwZhMl5WG02
 9ff+Pgxap/Pr2BGqd5SsjiHIy8V7ktsLdXkdYJDm8yibX/rY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: mhTrUg5qvnK3IgDFzptZ0jV1frOeer6n
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b243be8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: mhTrUg5qvnK3IgDFzptZ0jV1frOeer6n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3n27eQk86Uj4
 EpWu4zgLu7Nk/eQ+vb0YQHFymM2H/wq3HG78ufUwSb/IVMV+28uJTVCnSrJUfAsHoofwh5TEN+w
 S6LH746DprubBB/XcO9JXYUBuBwGwWSAjufetE9aNPltYrneL9MpTzUbdgaAM/3BKR+F3EkOa9y
 enM6yIHlWi2obxLUu0XNbtslxsfQ7HnDRUATC76gKod/FLSEcJ/5+AL1JGqk6mp5Luo0cTe1lFb
 LHVUhpxolcaVBLITPW18ao9Wo6NXB4gQSB9qWmn3xGeqE6ULumImD5DWtHoBg+BnpLqdAeO/HDs
 ElQazRQREJ5PX6gOa6xMEFg0wRXbTTv415o7B023k21ZcOWeQV1e5i+mG6ujRMJBrdYn5e+pPyu
 rzFqANUalPzEz20c438sErl6h4ANm9/WsddWIiPhfLKHYBPDJvLPZSiHPFvMvJBUYhR3zEWjweG
 RaRkSVsWCdI6LNlZLBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX85L0vSKKMxPd
 RK7M4gdtbISiZSueVPiAh3ceY28T4XfHdOUbbGI+I1MqfuO8Np5j1hI+OevnYVxW9UgNjkWFds9
 ce1MF1OoqS4qp8CgKNo4rht7hd3M0OI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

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

