Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004585;
	b=XHo+Zfe9eu3K6ac12jg6Fg+WvWOOHKNkZhWuJ59w5enBM4r4F6OnCc/aZ2J58oOr2MGA
	 UVPwZLBO7C+yGQ0AJXCf8PnE56p0A/4r4E60rdZEWf+x2hRwaBA/DD1iyWvcez34Aoodd
	 4R6Mr+ggnrcliUGdPgzD3SqfXGmoc7yRfIhmvmfFdKqnMwywpKdrPxpQnlSAHgDUifNyK
	 5JDLyh/EhajxKGsL0Y8IIs+cFDrNvGxtcpQ99h1N37v+fBK9MWVC8sNcaTrzDULQ0a6La
	 wQBteRI0/OjUpww03Kzl13tKYcMPXq9svR3yuixuxOiC2tAjvVUmW1Wa2EX+ys874mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
	b=uwOry281BWjwVn26yMEE1gr/b8bjKP4EE03vyq9Zf3EVexwHaL+tY0gj+DPcJ1J5J32v
	 TQptYRCvYi3326XAbkLApZ7RQh9Sqncq4rZ5uIz3p4HCU877SeI30q28Ajuzu94q93e8N
	 2y+CAS/JMeBhPAZdEXwSDjNOWYMZMt+j/rTR4u1IfGiHz2IPaDnz/kpuBFroJtc/Drlob
	 1+5dhtr7aPIM6Z3S+W/LpdWJ7fWo3vGUgQ2NWyDv19LavCaatjGzpnDtGKxPp2Z6i+3GY
	 cTOqrTMiLy7M/1ttqigNOhpwKVxV5mLliFHgM/Ajh++ugVSKD9k3iORB/BR4uPIw4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oY4QA9g9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwXaBy6P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC4606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oY4QA9g9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwXaBy6P
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Lwr4190616
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=; b=oY4QA9g9HLs+cpbF
	57uPA7pIwtW2H2D4kfDcTTD+HGSD+gtYdojBZVaLCz1sJ+RXAcHCXlIVclFMfm4b
	v0orCCONBEEUFR4DuRBQHzSYABm63z1gw14MCdOv+caf+dnd1oanJq9EJWIHxjxC
	Qzh9VDR/W0Wedan2rqmrtUiIFIaQ06QLzXFofUfYpVe41wrjBWqmdChIUzyPHxHH
	Znpe33qktqcJhRRF3RwKvERJRKb/MmRA8lr5ZI5Q1XtdaaJvYIe8vflz4cvA9f4g
	U7YEp5Y2bNqc8KpluM8MByhF0i+gdEnQ9KCXczIPuL1BNJGW1FXnxLWvZuazNsYt
	bXl7nA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53hry6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:03 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso1934698c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004583; x=1798609383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
        b=bwXaBy6PD+K5fEZcK5QEJ8jHsW7KHJQjd4JfYVwd6bWLjUm7kxZkAynrfgiWGrMhbj
         waQih7STC4hrHPfeMBvMiyGtN3u1zHgRUQcFLOXy+kqSbmiUCXSgomF2MNL/hH/I+5CP
         MVzfTt1OrMeCwXeo12AZZG7oMer+r6qbrg5qt4ZZ+34kzmPlziB2kKrsfbUlUKQVIYDn
         BbgEkhlQTx1xm/uOmVnbXfCWuC544V3hLXr1YYtq4iqGfxFYqYy9CxvOiZZzcNSWdWOQ
         wLRrqlMT7H84/CTvQUrD8ykW2rzjt1bUL9X8yElrlrZfjiDq1K0rBEUm+6CqgH3DP3hr
         6WHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004583; x=1798609383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
        b=u2LEOM1qL1ao4lnz/1XK0lkmPXymZJ1KvdkCEgF/Kakqqwsd7WQhwQyZ+Q4K9AYAVD
         F0WRJllDc9NkE3mChujHjCCz/7P42KTO5Ojlt2P8708n22pbxSIJV9U/E7rOdP730TXv
         xf6tjwwoAAJ1vp8CIMKGbrZbMF3nvq6c7I6XMXkc61XrGSL82hojfzhhcX1sd3ctIOjP
         Ovgm1Pa9PilnwACDNVN0djmXrS5W34t9WrzAL3dd4CqTakF/ZX3sx2K8e1H/XUA2QfH3
         mq+UaCBdax55a2+FRQsOBgk/xBS0Bmy9LyBuMuWimaD1wWa+PY/hTbsf1ItJWok/H6SW
         O1DA==
X-Gm-Message-State: AB4q+uGa3XSqLhKfGYLABS1DCWArEYFZ8ugyrQ/Pmha/oADiZaVZ46+s
	HmD31LaGicah7jf0F/WqJZ+qmmzYqrxG23Ttt3GD//n7y05S9R/RMw5lGOz8biRNn4nYabxW56c
	HvZXfe1FOL7a4vtov9R5GPgtjrO7XrRISvwuVVA0bkAcZUuggvlOpeVlebIMmrOoRm5ep
X-Gm-Gg: AZFdTZeZWJOc1e98t47i+HL8+2zm/vZ/Xu8rqe1wtOgJMdHk9c/BaucJl7MaZSuGIeN
	ZqssVds6yewHF3nekn2aFcVIxIGJLD5ZBOifUjSOh0CqbLpMYysxj36Ssse+xIfu6bgjjl502Z4
	R5y0tR49VrQE5UwVo/NuA3hNJUuPNn76PvT9OJHLIatLyzBjH3AEB21sQ2j80Lg7EIfOR4DLl0K
	q9bvp0nSK7YfGquj7pKKVtq9asDUjjmz/T2TCkXn0fnWoNaRm5p2SkVSGdTp++qQcn9i6CO509w
	5RTowijITW35RwxuzqkuYrWpeBUVmsVZhXzTSepv29502X1SpDOGystQ/4hOrxjbiKOyFejhPgG
	JGiUosw/KBEnlC7V3z7UX61PCYsC1K5It68n5iJTmzfox00z/23eb3e4Ua1yFG45+IKwAXWvcGP
	BtyLJ+Nw3+HY+65UsmdqY=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr6093485eec.21.1798004583276;
        Tue, 22 Dec 2026 21:43:03 -0800 (PST)
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr6093460eec.21.1798004582704;
        Tue, 22 Dec 2026 21:43:02 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:47 +0530
Subject: [PATCH 02/22] arm64: dts: qcom: kodiak: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-2-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3575;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=j93oUeISCvz8OVyu2y2sMLLtlMca/WqXi2TXd7Do75A=;
 b=74au2OQ2/m3v34jhnbxZIKhoROrZWqSCSBC4+GHPyw3uSP8HWRt/eCnPaKls0LD9mDxN94X31
 rUgyqQPk1rSAsOQGIdIi9VWXEfmnkxNGvNvCzNnBKX2gedjivV2V1tL
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXyoUAAWVVt2Y5
 IJAz+wTX2JJcJIQnM17SOsYa5TacqEt72oOYRnl9U68pGgQk3dWPbwUrl3RUmJpMaB8/L1xF38t
 x/2m0q1qnkxnVqFgAn2HGP7axDCqlzRVPmZJ2ODR9Rmc5xboI3oiH068VMPsPtCSdxZo2DXljld
 CMTYQzuDFZvGZAvuA36CAphMggDJKkFffZqRO9BO6NcU9mD7JVW4o4Ov+wQ0sIiPGatehFHpIoj
 rO8/R4h9KlMCjIdUk0EJqBhBJf7ZJhJtSwInZOWkWNeoBJJI4Twq3a1+2LCa2cWdsJnCyOLMxCM
 274+F8/HkSK4nTly10/bVfNsls1xlNTH/l1WUnduYSPA2wsn6HuV57Yjpz9uP9vgxiA8290GjMy
 +MtTwj2uh/XpEzlsaRrSeH0i27H/hGkfItmCzHJ4Tio6zfEOGTI5CoY/ZhmU33XBTBvbbYvV6/2
 6TLRKyfJ2r/1/0bJhOQ==
X-Proofpoint-GUID: Z8BnCDqSgUlPVQsCz5KIJne-BPIJVU6J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXx/nEaOzP4GZs
 TQgUeAluxjtGPr++EWdkIp+B7IvpG1A3YCvsH8iTHVI1jqDLdw/BmCEbLsu2a65uQsDMk5z8QiB
 DEfros3AtkVxukE/xw6P7vCVDYfVtb4=
X-Proofpoint-ORIG-GUID: Z8BnCDqSgUlPVQsCz5KIJne-BPIJVU6J
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b5f67 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on Kodiak to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 47c8bdba6648..d1672a226110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2237,6 +2237,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2316,6 +2318,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie0_port: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2372,6 +2402,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2456,6 +2488,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

