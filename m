Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106679;
	b=MUq/SImmn795JZux+EAt+Q+AtHQj2wH6v9eRjh8xQlNScxZ/MPFmrTfzujAN5JYh9/qb
	 RQdLJPoHAu+R0KfAHtEEhpeS0aUqp0+t9HLyK/ASfi7uQ1R4Hs/6wxnVFD+qUuBh8kK6b
	 zyPHnOUw7hWMj5kuRXma8pPxvli4Y2/4kQO50MLGJCemifBiNRmGeMVX44z66G4YBmaNA
	 cC0ilDCizrvZ6QwHh2r5j25AgpbXuQ8iojnTW9zJj0I3RZE0qJfsrBQCgJ359XxZ831H/
	 BdbAUkBiFQXdxgPjQgWL801VRKeU2peaE0Kq0tp31F89FDJErWo/r9DLl91Q+i3FHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
	b=bxyRaaulBs3rgCbTIrqyHrrvtNglee/cTojIwYSXL1ad/pn7b1UBurkC1w81g2ZDyigO
	 OMN5J1FIRmaBUsw/18AMZ5ZOURfvf4V7an7GX1HrLoYXEkbL3bJUdwCi/Y74owJqOOzyo
	 Q6Ml8Z404MDxTBAB3qo0C3BNiu+5EzDUoNEfNmj03f2IVZLaOtk/CJTgp8nPVb6FFI/tv
	 qwfGD6u3i+lDUlNdtgFskG79CmU7ZMkA1DZOWcEU9LO2BHfIIiFVB49EYMZw33kPFfj5F
	 8vhn8/Il//6fFitS1V76Z1rfzCIaiLVMz7UGgmLZ/aLLf04kzTQBZAaT/RxNlWcVVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3B8606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbXUaGq3;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWze0aVp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157Pc63936086
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:31:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FvZAQnzICsyobSIsR9hGeh
	B4EGrZ5pvc0bN+bBhtYWY=; b=KbXUaGq3ltdp+oSZXQ3gkzmmY5VcDy1SCSPrYP
	vnBWG9Vq5xn0RIoMgy8aNo1bJj2C20Z3iatyG/vV0BOZambhFTHd4Z7LPLXLtBPc
	a1EEWlwaFCSeFuDK/cm9opGrEtdNA8vyb+wRhLnutxEn1e0IZEiDnMFDYrfpFzG+
	Ey7VxxO77iWbzII3kqqmKwOli/wd9p5A7ZDcyA885aIyMeROon1uXB1bcZ3VgO+b
	kiZe1Uq7yPYgndM5DUS6MCudNHNGwIAD4BpsZ/1dagwCMNm4XgSE7Eun7PvQkJeG
	SxqDh5DFsNChQzLUU40ZlYvM7JMZMo0Zkr3NsH3XB/2EZECA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth09c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:31:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so4410337a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796106678; x=1796711478; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=aWze0aVpb+5ieHDpV142CW7Bm1gVosSVBL/ZTZROdSRzgG1PESs5nkl9ZOUwt4s4ez
         yNryANSGLyxAtuVkXrZ88WpvvAK/yQGmVIeaucOk89rY8ba8VWW/H5mFRTSJyXnLgd+e
         rHTuxZ0jpS8DIih7bOZ0tr2ByK9MXd5uf3dDKvpIhwowVriWCeD+zxAoFJIixvlNS6wW
         +C/8JjzO2Zz8RIKH9HCxe80aHSKM0G84fE+o0VDQ3s0yoamH5bvRfUu1x8yfgot7K1LZ
         q4tWuhlYs65Ia1NOILvBBPLLk8KwaRPJL88BhqWuYxzukNkGvkyKZaU86VFPg0VZo3Ie
         wWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106678; x=1796711478;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FvZAQnzICsyobSIsR9hGehB4EGrZ5pvc0bN+bBhtYWY=;
        b=hTwOyYr6r66/28w32p+vRA9uwC5zc/0GK2BBKmP2nA3w3cZhlqvCNiz6L0/gZ1Uu3g
         mWEdsziDDucEYblUj8T2vwqmtym5ZIWZRSzoPR4D+B8ltU+xZhMS62JTKhQ0LaDujyss
         pgnQNtgIL8/KJ2KcxteEL8iBbdIp0+KAgm1PJ98ohIT7XJRyqqXpPIyKrcyI8MEDVIM/
         dFtjNVa0Kz7xLbiNx0IhNNLGi8WsKHha3RJ34zBAN9i+pPX0tgFZFH85vXjhJOuvjDZj
         dIisFLBpJOBG1gEXjs+x7GVacTfUcQTGFWbVdPrP5m8VZNhnW4AvSxY9NjO4wRAWt47J
         jtDg==
X-Gm-Message-State: APuU4Z8f8Lkjodw3XOP9b160r2iZenYkZppY/NdwMIdq3O0jrGdrAFpj
	1Pp1SRFf5nUZfFtHNfRz564LXyHEJ1uT2XBdbK2v2fb11s3g5/SZfUNwoqgip0uDQzWfEVn8vl4
	6CQCN9WV06BTYBHiqTK+78q45ObRffXYCwLQ617yGQbXE6hEXa/qPJrjZf2fdZ9xu+T3MCrRb8u
	tx9nU=
X-Gm-Gg: AZFdTZeekMgL02JWWiGyZYhF34Ygn8fON2dXKKHeE0CS4/Mj9AzHi1u5SpSpte5/ke7
	oucTw6tEH6OL4fdUr/v8OR+u0hPZBBox2b8AFLYEmZWIntz7dJnsIMzpYJc4Mni4fRuoxp5dQSQ
	XfUSnNSBEfisMvge/Bkcnk6Jwebni/jhV8gnsWSb0YbZnEq64qMBUOM4kZOPVeUFuvvfkLpTktu
	VADzU80mDqi/o0wDyx4zPiYu7sXmkRvZIgnTAyAWwwlQ3qCTAPbCcFxzGoFPHdb8PoR3Y6MzRSp
	AsN8J3yAaKZTn5CMOKvJlIQMUmWaq61aCBerp3GP57hqXXlWktZP7pJIZ8tYWxBH63dzw9ICTGk
	2zwH7QEvP+un5VigDonsm4olBQs+nIScuk9iBpoU4lwzkTKDGWuw9dbiJnTAJy2nKsb9ZiJ36QP
	2EWNB5JbqweaqhXfM0GVW1+n6dwiDKGA5Xt0s=
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429865a91.47.1796106677717;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b41c96cde4mr39429832a91.47.1796106677166;
        Mon, 30 Nov 2026 22:31:17 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm60215719a91.5.2026.11.30.22.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:31:16 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:30:57 +0800
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: enable ETR and CTCU
 devices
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
Message-Id: <20261201-add-etr-ctcu-for-kaanapali-v2-1-91f1d133f7c5@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKFpDmsC/42NQQ6CMBBFr0K6dgit0qor72FYDO0gE4FiC0RDu
 LuVE7j5yfuL91YRKTBFcc1WEWjhyH5IoA6ZsC0ODwJ2iYUqlC6MPAE6BzQFsJOdofEBnogDjtg
 xXBB1rS7GmLMVSTAGavi9y+9V4pbj5MNnby3y9/6lXSRIqKm0zuDR6lLffIz5a8bO+r7P04hq2
 7Yv74YB2csAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796106673; l=4969;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=y0A0DgnHN7iLI/ak8V8qrAu1y7vQTCPPRqGz330vpZM=;
 b=b7FU0nfuPSgzVsVZg6HjRrqBLoD8XzHiU9dBYG0h1lGxsPdy6eBA1Hf6XQrOTZJTUea8VfgL2
 YIbkke8981BA4EGlaunX8u0WFa9A55IrRHqQPd2nQqlknocSOwXKIwI
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: K6bR1RnIsL0w5l0MZULRfAzxG5tjADHm
X-Proofpoint-GUID: K6bR1RnIsL0w5l0MZULRfAzxG5tjADHm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfXw56DsqK7RGhe
 yU7MwJ+jXolSPJ2rZgHK0MkmyKaBo8m02kIiiJEWueKLYnzjXYJfcdg+sk/2KTGWQc+h0skFkEo
 6gc4IMSzKXs6MCzBFeMZtEh43VL0dKg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNSBTYWx0ZWRfXwyv3ycITy+v4
 xAH1bXEQvFAU9Juk+0A4jSqpsKzS3S3OQ+eVxqPTAPNOR8RmkyDSoeygcgdQinLYQe7HDC8xUdk
 YcpRb+L9AjGA9dY94/pMouXpgfFUHd7uSQTVbWzil6nLDCeJ3tc/ttoF8vV3YPQ6bTfS0BmYaeI
 qIJO80aE43HPEhNszmKnrUjpsXtkd2KlxazP9DU7LRIrP3XnHHQh6x16GfjMQigv/pCQCgALV/G
 naBTQN3xRofrPNcLzpDyOxC80QLyP3OFuVLzkq0dXz2dCWjZh1A6aOiQXIikzRNbdHJwrcxuWbp
 4Kuy/dDb1KyFiY/PU3mks5F21AuyFo+Qt08NyZquIjFaek1DDxQeq9ZrOq3lAc84FfOnMRkRxBh
 Mt48cD78oQX1p3Ww6ydWQJQWBOGCWr1JgnO8614GhoD8h229HGcmZW6XVDv9MSDPcXgL9cnYbxf
 7lNHhwHE3sZ1nUlWNOA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e69b6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kFQAvpsttJVeTngcj60A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010025

Embedded Trace Router(ETR) is working as a DDR memory sink to collect
tracing data from source device and the CTCU device serves as the
control unit for the ETR device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v2:
- Collect tags from Konrad and Abel.
- rebased on tag next-20261130.
- Link to v1: https://lore.kernel.org/r/20260714-add-etr-ctcu-for-kaanapali-v1-1-be5cd7a3c656@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 176 ++++++++++++++++++++++++++++++++
 1 file changed, 176 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..6bd5f93123ef 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4739,6 +4739,35 @@ card-detect-pins {
 			};
 		};
 
+		ctcu@10001000 {
+			compatible = "qcom,kaanapali-ctcu", "qcom,sa8775p-ctcu";
+			reg = <0x0 0x10001000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb";
+
+			in-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					ctcu_in0: endpoint {
+						remote-endpoint = <&tmc_etr_out>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					ctcu_in1: endpoint {
+						remote-endpoint = <&tmc_etr1_out>;
+					};
+				};
+			};
+		};
+
 		stm@10002000 {
 			compatible = "arm,coresight-stm", "arm,primecell";
 			reg = <0x0 0x10002000 0x0 0x1000>,
@@ -4878,6 +4907,121 @@ funnel_in0_out: endpoint {
 			};
 		};
 
+		replicator@10046000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x10046000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_qdss_in: endpoint {
+						remote-endpoint = <&replicator_swao_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_qdss_out: endpoint {
+						remote-endpoint = <&replicator_etr_in>;
+					};
+				};
+			};
+		};
+
+		tmc@10048000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x10048000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x04e0 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr_in: endpoint {
+						remote-endpoint = <&replicator_etr_out0>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr_out: endpoint {
+						remote-endpoint = <&ctcu_in0>;
+					};
+				};
+			};
+		};
+
+		replicator@1004e000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x1004e000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_etr_in: endpoint {
+						remote-endpoint = <&replicator_qdss_out>;
+					};
+				};
+			};
+
+			out-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					replicator_etr_out0: endpoint {
+						remote-endpoint = <&tmc_etr_in>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					replicator_etr_out1: endpoint {
+						remote-endpoint = <&tmc_etr1_in>;
+					};
+				};
+			};
+		};
+
+		tmc@1004f000 {
+			compatible = "arm,coresight-tmc", "arm,primecell";
+			reg = <0x0 0x1004f000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			iommus = <&apps_smmu 0x0500 0x0>;
+			arm,scatter-gather;
+
+			in-ports {
+				port {
+					tmc_etr1_in: endpoint {
+						remote-endpoint = <&replicator_etr_out1>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					tmc_etr1_out: endpoint {
+						remote-endpoint = <&ctcu_in1>;
+					};
+				};
+			};
+		};
+
 		tpdm@11000000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x11000000 0x0 0x1000>;
@@ -5692,6 +5836,38 @@ tmc_etf_in: endpoint {
 					};
 				};
 			};
+
+			out-ports {
+				port {
+					tmc_etf_out: endpoint {
+						remote-endpoint = <&replicator_swao_in>;
+					};
+				};
+			};
+		};
+
+		replicator@11306000 {
+			compatible = "arm,coresight-dynamic-replicator", "arm,primecell";
+			reg = <0x0 0x11306000 0x0 0x1000>;
+
+			clocks = <&aoss_qmp>;
+			clock-names = "apb_pclk";
+
+			in-ports {
+				port {
+					replicator_swao_in: endpoint {
+						remote-endpoint = <&tmc_etf_out>;
+					};
+				};
+			};
+
+			out-ports {
+				port {
+					replicator_swao_out0: endpoint {
+						remote-endpoint = <&replicator_qdss_in>;
+					};
+				};
+			};
 		};
 
 		tpda@11308000 {

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260714-add-etr-ctcu-for-kaanapali-9aa6b297778c

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

