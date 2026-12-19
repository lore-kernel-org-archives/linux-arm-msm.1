Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653825;
	b=g9dDMjijpK/Pn3jdV+IIlcvtsFFciWf0gzu3dqPhNpmMGRe4N1N9d58ayn1hrlGVTmo/
	 hhdY3eG0lUV/Iev+h37a0/fkbHf9Px3U0TDLp3u2ki7Kx3HIHRL0A76A7zdTs9uDMBJb/
	 dlDOxiiKnoNN4ZgOaXzR8eGOU719bvYH1AWUwOszZvl+oD+IG7k8gtNgxXjQcwnxRAIlH
	 nTqEI8QVfA0KAZQkmew/nbEEt1uUVTanIVQXRRVuEfOrCVU+jckKzsxw1h8URPj5dyv95
	 rLnktwW4J64r3CeLPlHy72FZUOx3hJJFryXyiOGTImzbi8IrFSp6f5jTHoCd5GFVxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
	b=ZRNvxqOUof4ppPioEQGzncZJDeZuu9p/oTaaVRXcmF/5xLWMBYQclR0qYKZ9GTO9IIfl
	 njaSEv3FQX2gUGmP7NXdZdzNtLOSJHUzrfIHmuxddR4lKfnGCoJ8FpQyXn+7ZJMbmQIaa
	 c5EHYwQPUbusOA4COTCQScUBxrFKEUiLnunuQIdFUsb925Wu1K92OpOqZsNqwkm0CDgoi
	 xgdbXvZoHXDVsy/JBucLmDOt/rUr/9Yj/klJ+xJPgRZQs++8ofh1CtZgnjb3NkcYX49TW
	 67I4FYXAxENkDeyvp1lDa5vNUTUlwfbYhB35G0QG//NCnJlqnOqcSQSnQ1ZDQTw/H5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE45606A337
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE45606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kwqB442846
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=; b=MaRcdfyyCveqPRpE
	pNiwHkMcP2fNDaQb7F028+e4DSHQZWcxO17g6iZ/R08j7rH4c2IJ/Oi5jJPPXCcj
	TruLqZHF5SCgNVJmX9xGiaw3C5KLYx7HzWAqTvS0afG5yBk2xn9I7WTIqyw7mrfT
	n/HD7mYjaiyQOGMXmCFtrgaoitnq9v7+dMe1iTFj3qx8O/tdcwElkEv4uh8w7Hu2
	prMtsySi6Ho/0BlpxUqEAJjjZdPztz7HFTdN9xlxggbY1ppmRdeACzUi5GhwV26z
	Lrtpg21YW6OgOSp+uz1IYNvoH1sTetKWz3lODXOIRwNvQN2OXiRozQgoXK3AEnFP
	8qjg5w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr6t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so2785469eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653822; x=1798258622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=J6AQ9dTi/b4GYFkmeFT7Qhpd/xKkj+6VUhRwwAdnLS5WqXBYLSaNlQI3vqL5IYilBB
         swu1vORJ2sI60KuqPu7dUY+qF71CZC9KqqRsicB6y78Jaczb5ibg879ECjNoG4bJ11Oq
         mupKQWtk9ZZkBdfYohJrcdz2661SVT4VaRabSVVK2qLHlpY71nmIlRzTUFQNMfZHbc6j
         40YpVnMDV9Fr/e6wrbebqR70dFo2P6XYyNpfDNCXTdhOHw4QvRyRv2Ukz2Xi7/8xGx8l
         yHZAfSAXHVBN0J0ipNJdOxvqW7MGOgYKL4Nayu+z2slstXzz244tVAQ1wRDQkD18kSA9
         xoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653822; x=1798258622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=mHQYtY1z3R2paAhXYZxQBi0uzZZKgz2tOTQCkGvSrSkLTMfGo44LL2FCJXDSyeCZzZ
         OAejkNHVSOSYbL/B/WuHVZdfAgdvz1t1DR5Tc7PCsSIS6cA5OnIozOzneVPhW+vIBdpr
         yP09sYWBWGvLsT0OcCH5+u2ikhGt0PIr1zcOU0ly6eY1lTyyYDiiGJztrT2kTMfZrAMR
         mPn1S7GjTH+12jofcbp794qqSXqa2M9j3iA5uyuH6A6feJf8HjtT31j8xA+W4F+JROvF
         S+lbbUMD4qXSqnR6vNi0ii8iGeO4HH1xSffaK+LctVietBMQA6VDdf4WgOGGs+brhl19
         xGOQ==
X-Forwarded-Encrypted: i=1; AL+hErHUJZU9BDjrUnym86k+ElttrAM/5LOFMNu3ZWKwwhQVKuE5rNbdLUeVxtiV6CXvdYZKhDCaaDK2stdaQuTa@vger.kernel.org
X-Gm-Message-State: AB4q+uFTy/Eiq9dl/4i6W8VpRaOZN5lHySEJC8YddDI6wGMBU9FqdSBc
	MGJm6ggG0V98XNwGKt5WDzyKlakucJwWlvPJY+rENoXqQRyoGyN0+Z95lvdEfmnCNFeDpVymZna
	y6oYk3POLzst+5z9MYbkbHEbckmUCfj2Sm5wAD3vZ5gRSbcZmln+5PT+SUL3Dw4kkmVx3
X-Gm-Gg: AZFdTZffMysFvFrkKvnN6CMA1S7i+fd/IZ2wrVYl5d9kNN0beJ4Ugq6Ww4PLWUTNus9
	Ci3CMrmVXA1sPSvVSPD85PU9b2UralbhS+DVAS55d7bxi8YyxGjMcyIpteIlEQfhlDNxUFmhCyD
	MhWAa9GxDEmYjf0liTrlK3140yJLuRe33GAi88aMzrHldeLhGYkVTuVxrcqfU7cMbCgKBIqZ9Ww
	09qhcwa8BHdhAikTFUGKFD+oCT2PDIrSEZiU4j+lOKwjtLcNclGCOue9jP5fG/f57lY87LDlgkM
	VCjOe5vs8PetYvpikap0HpSmk48HQv/LGzgdnIBp6ntJh7qNs9VmPt/yHfdPwibo6mNq2j/+94E
	EVcJ5P4zoYlthh8J07Q9pP77Jd6EoCRXsgchv5jU/nBQp0/OfofVNiC+GiJ+6V6IJtcnv7bMDxZ
	V9c9mm/4Fz6aH9CRXMfCxarQr9j2n9GsJEZEyP2n07PjG9ax7HAfYsw6ItMWkvKIehH4nTlKTF3
	f/Fqa83cZB3qabSlw==
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323653c88.6.1797653822278;
        Fri, 18 Dec 2026 20:17:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323600c88.6.1797653821790;
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:35 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261219-icc-v3-3-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: a2soSUJzVTN1F3X2JdyCSWlpe3D87gV-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXz5XRiASWZePO
 BCZ2AUDP85ewJYcuTOARmlO7upUKZIF3evPo9BUiKcEPBFf3XI7M+TqKXaARAsDWvVZ40jndl3H
 exzW1ZY3JeEwt3J4g7nG/zuNT0djxEQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX6peyp+kH1Crz
 tRzWrWXK5j6/PLRx6QTCchiTHTSISy2MGGqgRxZxjtzuulMAOjMkxwPJsydOj16OLrR9aNCTsP7
 vHCjJjbiXVykCmRODCc2JVzwB1VgzM9+SMzmlB/MTcv+CQ3p3E3vHmGKm6q51qBZq8P1YihM2gq
 tIjAvr1N+MQBCWg9ivt3SRr5O9urcsWuBB2RwaxU7WCzxG5YOBcrVJTWyMmGVteUzpxC1ociC0k
 KwKwGiE7BgNs2rr41sg6gbHD+J0VF1tcYWjZdRNcgJXYh3onfnDFvrmhdtoVkIrl7TqCJjh0DIx
 go4mX1RzMOANOC3kHuoebgfHgGcRY04KUB6IO4umyCjJbhTrHKVKciQuLJWR4bWDyk3iNlMa3Lp
 yoTb2uSHtNXaAqbEwQdsN5DJzdJLnyfy71hcrsa3ccOuhZJ1Z/BdrcTJY9GoYooO+ixJhOnEv9W
 B+hCbR3l4OeUMHpdzIg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26053f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: a2soSUJzVTN1F3X2JdyCSWlpe3D87gV-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

