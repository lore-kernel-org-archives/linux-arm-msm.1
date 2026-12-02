Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210896;
	b=zXQ9t1OW11Iey0PkNpt+tgaS0azGozoXxcNynzMru85dz5Dkuid1vIkBPjwuQWm8xlie
	 NMBooNGxT1rAG83KfhTDHmDRKww20hkaYlgjwQ4fNW+d+KRDzFLiGr7kZgGuoAx/+zgEY
	 9dscyY8eslZqCNdw/AKi2KHWpR418dEtRnUblIMtuRZkhw9pa8NbA1UzUW9qA3oEmmz6m
	 eQ9c10iSpd13Fx1rdWUKcKY3p1ElPAntFiDRd3cM3nRJqiaShS2LATxgZeHQ2eSlF3L1z
	 JTopU+tKBVRBap25omV9nKe3F8lRKcYlG+czfsbx4CBw1sQTe5iLiYvwcZ+7/v0Zn9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
	b=iIP/aw1CraPTqd21FHjEdIyVdV+H+kEYGgSsF95l+R+NBD7eNrH94BLYXnCaqsVG8KaZ
	 19/t/ZyCwdH9ZrM0dQQZN0fZ2KcwhsAMi4MK8e2e37z/Ixg4+q7rhydJhmvFYxAJmluzx
	 rtvRl4778CJIcSjnklnXXdpv/WHpQyHSrjhvrgGxtomz3aqVwfF47wccDRZcex75lkHkb
	 dKHJrME2W+ksgFv38Mvlxb7aLbhtzN8XUO8sdtcr2LzwNiIIPR/YHhyQeTcJhhLyes7za
	 yw8fgFm7Z8kX7jcUKWGqUuivfdvybUOxT8Evkmt7aEvR10HqmXGQvRhKxzEhAqahqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJl0U0uC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g3+NhBQN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F36E606A687
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F36E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJl0U0uC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g3+NhBQN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJ0T672436
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:28:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=; b=SJl0U0uCVqhvrtvp
	0vrEN/+Xd/FegAUUdvZxnZ+GOvlYW9+EnhRIS/m9aeqdDQ6UwjR8oDiadY7Oou/1
	2EegBtjK3bnrppmx1cDbYCcLNrM1Qizt2EyER5F+tTk0SaBy6tggXXQrir+alHqL
	psn8FvWdpDj4ZVZn4i6Fr8Qv5craGkEWlQt167yyY5LNRO+Z9oPlu5cLNPqZlpwD
	UIWcbk/Ur6J77BTh0USclPzhISDfRMbrfkm7UjEOzXiY2NDkGGvaWQmtBeIb3Yro
	nNVrDFPII1ZHc97fQ7dW4QErwq+TR4N1xqZSO+p+VotLTluEXM9sxLJ3RJpG7Lg0
	VlfeWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3asy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:28:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso434358185a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210895; x=1796815695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
        b=g3+NhBQNtsFBfErTxtEq2uIXyh+7qN9k++fy1hhSRnlKexuo4XTTSukfueT0AvxVsK
         onkjpeFJ9YU9I4EHhDRmGDn6LuZ9aeUes3cC4H/QSnx07lIG00N7MYfLyxc40e0BjioL
         i0pBr+B84QuOgXI0WtUAM2CxT+XTZr72P+/9Sz4Dr+B3K+H+H7PBALxzowtt4H2mRmHu
         6e5f++bohI/q9Zwd9NCU431ETlv0/lJMW7lUYJjiRODTHCPSh2zeroBoyIjOn2apaPOH
         kUPjrQOo3uAFsABGrNtr4c0er1Tn4305OGTzer0zvA/CikH1YfO4BaZKC3tKTrUlDOFC
         y5bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210895; x=1796815695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JhGHixMJWQAJ3bKq74zMPMz1tAq6uVNCIB6t4RBcXs=;
        b=QAs7W8gQSHClOovBtOpY6zvBz4ru42FqW9aSVanA72NBw7MK2sAbpMVNyXcTzPNmj8
         iOjyoHM8MTow8D9r/NkFu7jL2866p29tN162zXybKUjgNTOmvlrhTh9H4CZaFHek5fxu
         6l2rZaT5SNHTLiBQ2jYCfjNAhb7GCni9lqulB5Sqascqoqx+Td9c4u2w6ujxL60pUHpm
         OUrS2FflChe2geDffRyCgYOqrTIIHQrnWTwwyhGUT0hTlnL/ZNgwVJzhyqd/AKfzEK1/
         Kiq5Oa3uiuER652QMbsAZhPYBrir7amFVtGjcvDZJKDkUhQOiUEHQvdJAQW5OM7+P/uc
         H06A==
X-Gm-Message-State: APuU4Z80nP7Bkxiey57OqBuYIL49rv8o8yPF/9bXOvHKKwO2GimdkGIn
	OJ1BJzRb8gOc69Nj43jKe70EpAJwcDCXEAjcIR6CBTOrDN9roH1dI8moKnopUV/ZRPZpVHM8lP4
	2WG/RhcSaB7HAOxtctEiCt9QJ4ODCw5EecTuDsosoq2RA3Cc1qSlVL1/CMIqxS/FtyKTW
X-Gm-Gg: AZFdTZfrCtPG2Gnx+vgh8F4IbOO8g92C2AE2IpO9LON4TNyF5ZuSTpDZKNxjmVgsylm
	ECU5fYCZO7TAwdvrdO/oeP7aiXqiBvxUZaEQD27W10fClzBpxHkhWH9JGzojV1bZy3iH5kTeEoH
	bZEdp9YogznVKZCPtseWHDSBk6i238ZuDUDrHacZAegdsofyvATmoaQJCEpJZVrENKCgc5OQWzq
	6cbWr1S+ZzGHrS8wk0yDiA49fW+g0Tap523WXPblubCRgFWItWZ91WsU4tJJHlYrFVMupLQmKoV
	vXAd3AI8c0oVzqy9iln53+dUJ2iwJx9Qp1Ccqz/Z7IUmRhG4+lUtcbgeEIJ9TNeCXCogp22l5P4
	8HHcJnASiLzivMz6qw+KO3ZL6u0AYzDfSa69TGoBPq+uCY1U1b9v7r6QQ/o1FeS8oHeCvHT3ySO
	qt5oAVKQp9W71UUPkKFRpCUyH7zg5WxHw4al/20YF2MaG2M7v+QVcDHUVzHf+phXs=
X-Received: by 2002:a05:620a:19a5:b0:93c:8881:8df3 with SMTP id af79cd13be357-949ba9cbe9amr7446799285a.46.1796210894362;
        Wed, 02 Dec 2026 03:28:14 -0800 (PST)
X-Received: by 2002:a05:620a:19a5:b0:93c:8881:8df3 with SMTP id af79cd13be357-949ba9cbe9amr7446793685a.46.1796210893856;
        Wed, 02 Dec 2026 03:28:13 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:05 +0100
Subject: [PATCH v2 3/6] dt-bindings: clock: qcom: document the Seca TCSR
 Clock Controller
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
Message-Id: <20261202-seca-clocks-v2-3-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3554;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=TFdvkog8sMtveJH9hO8Br5Ns9MnAENFIJzvoAO5WBts=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFJJeim9RHosg/PbirOOnOtPmYVf6daY1qi
 L1Wc8/WNN+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w6+OD/9prKvza8X2Wy63CoaP82KdBqe7LJWSd5+sRQgc7HA+QUYm5iqJ3cGBbxfrEbmLPLo1NrA
 ooNdIJKtpdib0GEgMvNYekarC+h3ZbGgoUCmKQ8ZpyKV3Dcj4c56+4k4Zw6GvWF6drqbUvZsPje
 5E0horHWzbLfhJRs+LM9qDmBaHE//FLRYmzHFdRuhg0o0W6H4Otn/lXaLD9eIrjFXYKqk+6N0WP
 +U+2+1zY1NXrL+pujTTme2rtZYwGRunFboYpTWFnxF2gmAnHQUyaWtNV93VwtZYvRIYVnQoKVYv
 W2pz26kCO/NoTQNIa5QHyijHYbif7u+84Oj8xiM+6qMhAN4d4DTzomFZdHzy38gQGS9Q8zoJtXq
 r15+xpOZwStlJxXwcMD4E3rfngm8zLwCic8D01/JH0tdo+xl3aWcAfp6Z2z/Lkc5PXpvaDZ97E2
 28AUXajfpwHiGK8Jc1v6e2AX+koJaca9X/DorENmvHkMuNFK5Bx7TLLHWaODv9+Fuko8ZYpKSEm
 NeY6hKITE7arkE8P/rAhjV5sqv9aHmfo8scg1gGJV0uEVhhQJxaHuoVVm+aYp6XeQpl/qLGIpsP
 NnslKpRG4doZvZosrA9QxClIVYR5g4xc2YsXgYUF/ht5H1u5032IT4cRVp1jk1kbOFJamQ2tL0i
 3Jivqxj5EjIhwfA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX2tt9LogsdKzU
 YY6Jm/l0f5SRwWVHAOOiyEknwmHsi1FBsrVNLBowbEkL9jJrGqJY0HLcrTrGSfq3mMTXFkXQ5Sg
 CsK+bgpAorVsFuz1xshcCZ7Nf6NJKjw=
X-Proofpoint-ORIG-GUID: F1BlBd0C_1g-pDFc6e02bhS_xqVlHmIb
X-Proofpoint-GUID: F1BlBd0C_1g-pDFc6e02bhS_xqVlHmIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX6qGo7WRFXF1y
 PeHiUSauasyMXp6HG/fYIlCJL6TK5L2hEFgkyrbg4BFAoiBrLAuOMB93GUzijjo7PAbwyG11ROh
 Axc7wqwOVvSxfDVSKhx+TJhXuLCRk4rSbEylw+1ME5JnTl7SNQja1+qrKzorMwMn95zRhOoAxre
 UHfpSZaKNYYfgFYpu4n79RNNGg5AWjjruPDTyT6wZL3mLH1Vyn22JRj0s1wNsbhddZIWHFue5/N
 tEopfw7RocmkVH0L0Ey8imZRj9B6j8Vovg/2znV29Ds3LnP2WXCRMngdlewSr2aUI/kyP66jFAd
 CXKQJeaay1vb8tbDGfeeetnbH1A6pgm/lLH2uz6hT4wUzdM7qbGzMfQQI2BGLv+4SYk1C4E3IOp
 iSd3xNkr6TQpXD7qRq/m1PlE7Xd+GApOiso1KsFj/qj20Y53BM5bkGnkBxKAiXTujLlNPfIsk4L
 8FmG5oef7Gaja9Xuwpw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b1000cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Eo1YCTbVZX2S2jacn6oA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add devicetree bindings for the Top Control and Status Register Clock
Controller on Qualcomm Seca SoCs.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  | 64 ++++++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-tcsrcc.h       | 25 +++++++++
 2 files changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..c1ba7827cb83c26fb99a3905c287426cba30a4af
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm TCSR clock control module provides the clocks on the Seca SoC.
+
+  See also:
+  - include/dt-bindings/clock/qcom,seca-tcsrcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-tcsr
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: TCXO pad clock
+
+  '#clock-cells':
+    const: 1
+
+  vdda-qref-1p2-supply: true
+  vdda-qref0-0p9-supply: true
+  vdda-qref1-0p9-supply: true
+  vdda-qref2-0p9-supply: true
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+  - vdda-qref-1p2-supply
+  - vdda-qref0-0p9-supply
+  - vdda-qref1-0p9-supply
+  - vdda-qref2-0p9-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+
+    clock-controller@f1d7000 {
+      compatible = "qcom,seca-tcsr";
+      reg = <0xf1d7000 0xf00c>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>;
+      #clock-cells = <1>;
+      vdda-qref-1p2-supply = <&vreg_px11>;
+      vdda-qref0-0p9-supply = <&vreg_l1h>;
+      vdda-qref1-0p9-supply = <&vreg_l1h>;
+      vdda-qref2-0p9-supply = <&vreg_l1h>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-tcsrcc.h b/include/dt-bindings/clock/qcom,seca-tcsrcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..ab77bb343a607813def35276fdbfda927accf346
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-tcsrcc.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_SECA_TCSRCC_H
+#define _DT_BINDINGS_CLK_QCOM_SECA_TCSRCC_H
+
+/* TCSR_CC clocks */
+#define TCSR_DP_RX_0_CLKREF_EN					0
+#define TCSR_DP_TX_0_CLKREF_EN					1
+#define TCSR_DP_TX_1_CLKREF_EN					2
+#define TCSR_DP_TX_2_CLKREF_EN					3
+#define TCSR_PCIE_CLKREF_EN					4
+#define TCSR_UFS_0_CLKREF_EN					5
+#define TCSR_UFS_1_CLKREF_EN					6
+#define TCSR_USB2_0_CLKREF_EN					7
+#define TCSR_USB2_1_CLKREF_EN					8
+#define TCSR_USB2_2_CLKREF_EN					9
+#define TCSR_USB3_0_CLKREF_EN					10
+#define TCSR_USB3_1_CLKREF_EN					11
+#define TCSR_UX_SGMII_0_CLKREF_EN				12
+#define TCSR_UX_SGMII_1_CLKREF_EN				13
+
+#endif

-- 
2.47.3

