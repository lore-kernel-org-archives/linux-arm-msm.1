Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826906;
	b=Irtrz4awX9lgyKd6krM3wpWwX1et4deGlBCutC9jxEd+0r7wRLxGqayv9t+qyuZ7Cbei
	 /VRyz6uzmtGQsTy3L9kLLMzNoIE0mItwzJjMd3m7qrQo2j9cdZCp3nCPdqoh2PlaQUYxz
	 uFenbe++zyba+aiNlCXs7JuiK25Aa+Y/lVWS6tM8torCpuFZiQdlvUdxPh5JHRixI4wJb
	 tKivpJt///FqasoaTXioXJK3JO+2viDlYEcaKBY7qa2d1N2eHOWCD2lYADItwmQ8ccIkD
	 Vi7z3SWp6YYJFkvZgNmLXkrmn5HO0KGUcz+IGn9zD9G13yffiMuZE7WrSQk3kk71Fug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
	b=xjhCHKKXuxQTt1ZrYze5ABGZ7bgejvFIoqjaQMNgeMbinUnsnXwIwlP/poGLrvMdaDUa
	 OxT5OXu0/aQuS+CBkMZyh8tEkkb/XXhP3HA8kPNUG+HXrnnyvf8DF6oq5LmZpBcMENDfM
	 6uPK3NUXDrfJci4ZExz1DYFFOSuXho8MyRcclR9yhHqO9h1RjrZqICMWw3l3d7U23TsJp
	 0smEc4aURenz5cWlVHXi41AbNsvAeb4rWgoHMS5U2PjYSWFgcV3UspXJU+YswGWOKtZO8
	 JA+vKjhtTMb3XkiLFHRwpKsGE3j69DCrGh3UYR6EpG7Y9EbAq2py70Z5gbDjjBjZolA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnfhd7nU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sm9MF7L9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B87606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B87606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnfhd7nU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sm9MF7L9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v7Ax3192885
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vFExsUSIWG2
	QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=; b=lnfhd7nU+0Y3Po5YTknn9uraZ7v
	EKz2u0RSIXvDM2DR5AUnuwl6I0p6CoItlg4EK2LSkaqB3g2KIAge+VIV88f+/I76
	GFsAXBCJsmTmHPixcmklf9Fcb8s7oeC/iQfAMH/LXmD7W9Hq8cQuIQajX5JPXM2S
	YQcyRRMZzwxE93HcK77VyL48jK2tGdTIWjH7A+QRrdRrXKxuMxQTnQVjjFmiAaks
	Mj/NLcm/3MfHv7ekBRaT/LU+GxD6F9JN8WAMbwtTi5hoW3LnJCwLKMtofR1gJXyb
	KJOrpc2byFi+kmRs5tiJNTXt1vLMNGLJSBGF0PhsURcvFyqYc0JXw2UTUoA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nvycd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:44 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so7730430eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826903; x=1798431703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
        b=Sm9MF7L9PfEe6apHgYa7JTCAM7uZj8SzJv3gYgv5XzZT0MjxwphcUwBhpL8Yr5ad8K
         w0RkLVkvq0BImdzJWcQW+VlThh0VyWGallAqRjZGcPJt84bLU+OGLgFijrCBdOnLtn9M
         NcCsLEnFLXyHJEUnZwo1ob0N1F/3BFsCjEMaf/1xSZ+Hjmp9sIHD8Un46e3L/23NXiXb
         pWgeBKKsz8Zp5O6Jhm8jEwgFq7lU2AJOgccTgMb5dNLlRUzvTn1/zHjkw65lpZplfzoQ
         zGzbsYxsyH3LM9/oLbdiY2KvE9GxbAO1iD3w++QYTXPgsjVlJ4t7B6PZR/r01uT/2NrA
         JNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826903; x=1798431703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
        b=iD7rSIUDCU7GjZpUhCdzBRk3O1zGkG75MODrTh9NL7MBJKVih02Po1l33JATTbY/J9
         8ragpFyYdcw/7yIRYIgq8JNQqNUtO7XDP3EzKFBs3HHJNWBGgeuECNf/Pi0HAN1b8F+e
         Oj3YKgyKgsWUry6oUoG7muK9ZJjpHFRm5fuyXMQrB2XQvwp8N8ReVp3szJhnVZmZMsTY
         c1yjvdRuGcJ4AAbLBHoWgfiayxiUZIqiCeqTpcAAmjB5hiIWS5cvLSJlCzI14iZ7ODPs
         eS6D+bvoJU1hUstYHo9kVOf3Yr2tTXi9P0MKl61Szgj0FLBFF4jxFELT3Ysp2pfL/oFD
         QZWA==
X-Forwarded-Encrypted: i=1; AL+hErGM6QOGQoiR4aatv73SnS3EzPs2qpO3BGFyOFVqwM3bUxMEJuigBO0saKUx2pW7cQQJNK8VPzG+kMnB3T/1@vger.kernel.org
X-Gm-Message-State: AB4q+uF36eeygRT/MZV1aaC2e/gD5Nke0fQDxG44O39Lbi+6o8SCRjOO
	Hh7BgmM+hj3PTL4uY3zeppJVQM1JZuOuSfbY202OTmNCfd86qVdzirjmx83jslHQvZ108To/s2x
	mtuBArdRa1Yj7KdX09T0gpFUt2q0a4mPqL3p0oENZIoeKAL6/bz39TbsmY+6Z2pc9Vaxz
X-Gm-Gg: AZFdTZf/d7g1cxeNmc+4ugLD93KsefM5RkofP/6gdRqKQgmORDqCz7/By5iVV+tOEIs
	DV9Ze528CrW1sgz0Akst5gPz3jyPJMqchXx29Iyx8b2j9OqIuZ/ZQ7ONuXSspLXBKO7ZkR8sS9k
	QnWTBfcrXy3wOrdtMuyBwqgAKW1ZnJ9AvdMSupFgQIgmQH1CXQwz/jMYubTGYPYDZ063u2n06iY
	RBqhkcA3orfBm2I4qeIbdOiu3DqXCD+efQ96oQaySe+sDXDS0Q5pV25U2qn2EPBf26o0AMqQuhg
	b4AacvENsWhuVUq/2Sg6lApuf447b4gZ9CSWeaDuWeWb545r7Gy60f6wO/+j1dr1jtFgsY0dF8l
	Sj32kyR5BayXdlSGHr9nGJCY174hDyA7W2fyeALr0nHYwiQVEj8Z/J/QEpVG4Wdep97VK8TU+vw
	tOaIDG3I5fZGt59yj7SmwSqVe0lg3zCKVxQ1J/hPqPMXY=
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr357299eec.17.1797826903402;
        Sun, 20 Dec 2026 20:21:43 -0800 (PST)
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr357255eec.17.1797826902879;
        Sun, 20 Dec 2026 20:21:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 1/3] arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
Date: Mon, 21 Dec 2026 12:21:20 +0800
Message-ID: <20261221042122.589741-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28a958 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=YBzuWTjwGWA_DxyxMcMA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: Z7K5HwLYUvOx5xZGXgMNdk94Y_hqYTwe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX8MhI4ANnaiid
 QllJ7yy3BzRi2Mg4aY/GfcZqZRKpjMkz+YfKOPcD/jdmUBkfOjtZCrUurjjSKzf/9No3pE0kAZp
 tnKBYx1HtJkj5gM2XrPTKPJzcngWbNBWNMWZi1xDUgd6raQMr+NdOS1phMxqEirDaN/CUZuZTZ+
 9JVRLGVK6kYuX4bbsKVk1ypx1Qh86phmu/bydFR6FY+gR3vqfSB7ldj72uTrbcoSaut4ZnvoAE1
 gi/GXF81VSxvZmrlyexeH197ZFKzKiq1G8BZ4bVcKVty//2bjTu/tq+j65H76NYKo9DUkJU/qFF
 THQrYmmLXPF+EljAwlvXENDd8/UI5Gr1t86qH0vZvdvO1uWPJyoC56QyjSx6PJTLszRXfrz+HI3
 fD871fMpC67d5L4KR+4zbqV6qPQ+Cx0wsjvHuiSZ0JjRPK8WlhUquNM7ByP67ibJUFaiuPnSAAX
 ZnQQEgqPzElSC7klDvw==
X-Proofpoint-ORIG-GUID: Z7K5HwLYUvOx5xZGXgMNdk94Y_hqYTwe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX4twnksg59wuq
 APCLX4z0GB3sFjne4vbgWZNhwskd+pacnJ0JHpea1sDU5P8ZjpGF/1vFLFBcpHuwnMzNtDOPXpM
 mZKj0VV/wgeWdYZMSTaEe7jPDw/nIPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Add device tree nodes to support ADSP1/2 which share HPASS clock/reset/NoC
resources with ADSP0 and must boot after it. The cluster relationship and
ADSP0's ownership of the shared resources are implied by the per-instance
compatibles, so no additional property is needed.

ADSP2 is not available on the "AD" SKUs, so disable it and its SMP2P node
in nord-sku-ad.dtsi.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  22 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi   |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++
 3 files changed, 250 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..135694e9da3a 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1144,6 +1144,28 @@ &remoteproc_adsp {
 			     "mx";
 };
 
+&remoteproc_adsp1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
+&remoteproc_adsp2 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_2 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
 &remoteproc_cdsp0 {
 	clocks = <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "xo";
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
index 7c3e976bc14e..df194693263d 100644
--- a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
@@ -35,6 +35,10 @@ &nsp3_tpdm1 {
 	status = "disabled";
 };
 
+&remoteproc_adsp2 {
+	status = "disabled";
+};
+
 &remoteproc_cdsp2 {
 	status = "disabled";
 };
@@ -43,6 +47,10 @@ &remoteproc_cdsp3 {
 	status = "disabled";
 };
 
+&smp2p_adsp2 {
+	status = "disabled";
+};
+
 &smp2p_cdsp2 {
 	status = "disabled";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ff290136bdf3..1ea451cbe4a1 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -969,6 +969,52 @@ smp2p_adsp_in: slave-kernel {
 		};
 	};
 
+	smp2p-adsp1 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <66>;
+
+		smp2p_adsp1_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp1_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p_adsp2: smp2p-adsp2 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <130>;
+
+		smp2p_adsp2_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp2_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
 	smp2p-cdsp0 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP0
@@ -2405,6 +2451,180 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		remoteproc_adsp1: remoteproc@6000000 {
+			compatible = "qcom,nord-adsp1-pas";
+			reg = <0x0 0x06000000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 155 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp1_mem>,
+					<&hpass_dsp1_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp1_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <66>;
+				label = "adsp1";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp1";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@b {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xb>;
+						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
+							 <&apps_smmu_0 0x0a4b 0x0040>,
+							 <&apps_smmu_0 0x0a6b 0x0000>,
+							 <&apps_smmu_0 0x0a8b 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@c {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xc>;
+						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
+							 <&apps_smmu_0 0x0a4c 0x0020>,
+							 <&apps_smmu_0 0x0a6c 0x0020>,
+							 <&apps_smmu_0 0x0a8c 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@d {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xd>;
+						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
+							 <&apps_smmu_0 0x0a4d 0x0020>,
+							 <&apps_smmu_0 0x0a6d 0x0020>,
+							 <&apps_smmu_0 0x0a8d 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@e {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xe>;
+						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
+							 <&apps_smmu_0 0x0a4e 0x0020>,
+							 <&apps_smmu_0 0x0a6e 0x0020>,
+							 <&apps_smmu_0 0x0a8e 0x0080>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
+		remoteproc_adsp2: remoteproc@6100000 {
+			compatible = "qcom,nord-adsp2-pas";
+			reg = <0x0 0x06100000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 178 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp2_mem>,
+					<&hpass_dsp2_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp2_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <130>;
+				label = "adsp2";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp2";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu_0 0x0a33 0x0040>,
+							 <&apps_smmu_0 0x0a53 0x0000>,
+							 <&apps_smmu_0 0x0a73 0x0040>,
+							 <&apps_smmu_0 0x0a93 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu_0 0x0a34 0x0040>,
+							 <&apps_smmu_0 0x0a54 0x0000>,
+							 <&apps_smmu_0 0x0a74 0x0040>,
+							 <&apps_smmu_0 0x0a94 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu_0 0x0a35 0x0000>,
+							 <&apps_smmu_0 0x0a55 0x0020>,
+							 <&apps_smmu_0 0x0a75 0x0020>,
+							 <&apps_smmu_0 0x0a95 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu_0 0x0a36 0x0000>,
+							 <&apps_smmu_0 0x0a56 0x0020>,
+							 <&apps_smmu_0 0x0a76 0x0020>,
+							 <&apps_smmu_0 0x0a96 0x0000>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

