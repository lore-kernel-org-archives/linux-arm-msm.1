Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004647;
	b=W3w4XVmSr0vuSin9mqEjqsDT5//aoObbHS4gSdpO3Xa6b+r1xmcGX+yP7Sy4tjc1Jx9W
	 7WUNBPTV4+LdHNTPbNz1hJ5535zMftF2zNjUjh/4WxLMw70Wb294SzJCdvMd0M4abCfsL
	 uuoz6OPGwNQjwSPGUExo0fqilyhxgEmGsi/zquiP8sljJhTqeA+ZA6EexByAHPAMKjakc
	 LFkhQkXnAoqwn9h9oTTsT99xdkLYu/7I2wvbOe14R/hp7yhwuc0JVKclQySeRdjREhAxH
	 ld8rolpPjKEfU5HT54YkPpHPAKa2Hjv+KEYKk+lLMDZ8xD8VleTZWS37AXEmwLegriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QDFY0A/5AaqHXxDBoStSgRmsouLXj2JtikuW2Nel3L0=;
	b=YlJtudjVOp+ZABq3foI8VXLQ3pBlt8HGCMEQdgsXUF2vGajVTYccmJ6BS3KyWIqrjVDh
	 FyHdGjn6y3J/VnFetENk0sGfVulc6n0njxhlfAzMuFKyRMA/LSz2qiy7qm46UuB+LKz4m
	 K+Ga0mtCpZ1OE7GoskjlEUopPElGF1kSQdqmi8GWyc9t5nv6fI2hPVy4eKLeqkH/c0tX5
	 QaqJFp1D2UVgA7axkcfyjZpYpTx0RKPmz7yuk0N76YgALBvKlC1Kq2e9hYD/17cYXx1ML
	 Nv0OdkIKbYgTcpPFB2cpTXIQAJ3VP3BdkFh1x0WlgWeclAdsIWdNyTcyozoe4EjLJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UeO3hVfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgVA7+4t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F91C606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F91C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UeO3hVfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgVA7+4t
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Ctb1349487
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QDFY0A/5AaqHXxDBoStSgRmsouLXj2JtikuW2Nel3L0=; b=UeO3hVfkN6fYasMA
	saySCSEyBw6i9lZDqp8ZJrGjqrDXsdhjtlL7wmvYZSaWU+StzsaNKaX26PLDnwN0
	5S//leOCzEVsgc64BZgg1HxpmCmw4brH659PoRGXZR5ed66MpC37Vfl62btzeEWK
	GjiAXmvkmQ6svq5ENii6BECu2E6kX5AdlmKEoBmT3x4jx0+UFbjl8lVdMYWIbQPe
	KWyAwONqOT2NEgbA/NkqU+HELFAdV1QmQipGFib3kPxacqcZFPSJIXUz++Pt4Rfq
	FzNCoYhMF1vEeOhXQ4y8wis85kyPWiDHLGFUqx4+Pu4G09AFW56RGEtlOqaeoY/E
	KyUoGQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9jur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so1535338eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004645; x=1798609445; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDFY0A/5AaqHXxDBoStSgRmsouLXj2JtikuW2Nel3L0=;
        b=DgVA7+4tLZI9YZ3KvLj/NnPAX6nbFWQ8rImDfQM5ndIVk80hoE/O+z8zMtTF7EAskR
         9TYbts1Lx7kX7/sspsZaS8QagK83SJ3H9oEAh7/X0TxzFGLyjaOIw00golj9KaHrtQqx
         JHRFmPMMW7Se5Nx79isSNQKIjALCdI04k89yRHlKN/fIqSYv0XcVYuine+FS+8Wduren
         ttuQD4sL5AXDMLbFSa1eY+33vzIp+cp0sMTQuKYIhEXFj2O/u4WweL693bYWFfBzTAJb
         SquiEHAgqTXTQyFajc9gQX8jLsnEEtC8tfu+k5mRoy5Dk1l4j4L0xI/ZimSgUEiAbHDd
         nwvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004645; x=1798609445;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDFY0A/5AaqHXxDBoStSgRmsouLXj2JtikuW2Nel3L0=;
        b=k435bXh4xCYIUs2gpWf4G3wezuJDX6Dc7XNqPoqE0Xlhpfh1wXhox9WevVJ3TPa7/z
         Hkstwy9YG5JL61gSRWpPvvetX8YvYWzdkIypGZyFtbor0MGfT0o1la24gusmF2G03kg5
         yokfBgxbQxFE8/Ixs0yMSqUSOAJEGR4xMBPG/zspWPX+vx4A0Sizt80IaQ0IDXyjFjyB
         xh12gNxLvpaHD6/pNoWB3nSeN92zScUHdxu5CGaH28fRzl6zGgSeshaSthK3PjaF5IoA
         KQhyOlIeLuwKaDxdJC4fBGm+KN1Y+R/y4tit+b0q4q66pq+DRq6wbMXVrvxf77C4jWXM
         VHbg==
X-Gm-Message-State: AB4q+uEhlybAqYS2F0P5jSLhls93G2PCMYt9GrU1Jyble0Scx3cWa8iK
	TjTqKW6Eopes/MkE4B9a29UE8o8k5Xw8jmcXdID8DG7u6u/gt18P+fcs99eDj3sx1glsCIrPlsh
	t8AV1JnCafipU1kfEKfPGoYytv3xTFLVDuUYn8u4o/13BYSzF7vjXTR9WyrFS9Go9c2AVPc0QZ4
	rj
X-Gm-Gg: AZFdTZcx9EXekyogqRhd0Txh8lCg/NxbOMvjON7VqnohPbvyt2mG8YK61dNDNJ4TyKT
	+rCOW5x3RA2wYGFWo7h3E4TrSe5VmUm/om7ilf4NbTSZZxwJNGpWu8UzTFbzpc+g/efiugfy4IE
	Oo8kCsng2IBNluhOCttCIEeRv6194j/ezhLd56j9Miwxqg+TvIWozzrBDHQFgqK/oqj2NA3IWl7
	bqP//jIk7UVRAhlU1a4bFVAbpm7XYMNFqIzXEB422K8aw8h4CUCPpSlwBq2seVlssivvnziMi7v
	zzjGqPpOO34JeJP0O6ew6Qr5AFzlkj3FUvLTeUB9n/jAV+m5mRxzlLTwlZqQQzfNzayfvTWzgcS
	+st6uhfxbdDLldYeY/rzV/llsy3fDuZiEhE6Mo3maehf6qopMHL1a9mV7OgbcT8YIkoqwcjNftC
	nBqndvZJ3FqKOk4WmESiI=
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr5620034eec.6.1798004644420;
        Tue, 22 Dec 2026 21:44:04 -0800 (PST)
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr5620010eec.6.1798004643849;
        Tue, 22 Dec 2026 21:44:03 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:03 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:03 +0530
Subject: [PATCH 18/22] arm64: dts: qcom: sdm845: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-18-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2781;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n5eSLadrFTKkdbAt2FKXCJNo2euz47qq/IgLhSvkTd0=;
 b=7aR867WbuATYN3dRb8ohgnCFNdoiE0D2kD5QLTor7a+lYw0wuJas3eDOxxmTMLw0T9AKLCNnE
 kEyZLgstHCDA95LjTfRHc+el850vlcxRUOfYUNW15q12F4pjcUUfMjs
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: S-vh13uC-vhHoECKahF-Lfs_KyLErD1B
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b5fa5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: S-vh13uC-vhHoECKahF-Lfs_KyLErD1B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX0GBwtpT3MCDT
 VRtsGabDxnsjNqkYYmGOWDN4ddwbrctSH01IVVNFebIx0jPS5cyaf5YlUSSiz/vSSYfL2/eRD7w
 dybXSKHFNLTQFOzAineqH8ZYIJolQqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/lybae5YLW/q
 IaZYKDWM69vDM1ThmOSWwBpEkPNN/ftbeVH1NuphE2OqMj62SUPuIXrBlgrYWRwsbKNZILplQw5
 9D7AUIEwe8iiphdWOGVK0ERneiiYSd/Xw/HY6Xx3nQNlQgpyoeenX4/i7rg5dK6d2vzmri6MXUR
 rNJRMeu6cR+EEaD3uVFjl2qclQ6oJnjig9AmzPcJ6EMHYbjNLyXY3RR0nSPzuauTstMkXp3neOy
 0z/Alkptpw0ceVhzI3IR0TS/bBzVA/IRgCrdBVWvNtGZDIFXHVhNGxHyaOLS3l6Sq/qb4I8Yd26
 psKdd46c3nlbKv35MEe6Ed8KI6gKonytRUJ+uKKKnebnh99zMfh9XR3YS7bT4sfS6lqGmsxgfZ4
 j+wHEHgfDOb5Nd0thltP1M3c2qs7oRKncSgcTGDSJKBCI199KjUjYyj1Yaamsi5x88Ik7O/ZV6s
 gWseV8VY0nqKDWRjUVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SDM845 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 52 ++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index ca706f5a5f38..7596a28cf0ca 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -2327,6 +2327,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2404,6 +2406,34 @@ &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie0_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2458,6 +2488,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2540,6 +2572,26 @@ &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

