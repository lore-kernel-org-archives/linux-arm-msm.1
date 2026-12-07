Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640504;
	b=CnMr0+wXeM2JvxeGxFWOJ0I7L8M8WoVOYMoh4NkAHIXKPEJyvPlx9HbTI1qmQujOqpgF
	 Ke4PXHpxk1hKqp49jmBDYlGPcomMli6dSkJJgW1OcHCKZGmU9+AAUI9+JY92fK5jxcO+6
	 zzT8ZkIWAAxEOP0WLDDERTscbTmgN51b/5Auza9Kvhm49SswCkPIJwNA1gSKNML0SWnsA
	 Gc24TT0VYxYtIPgHyBoDXM/yGWd+ZfmJ8GI9QKAn2kc7mpSZNCeQWag5KbKltkL/eJV/6
	 AKHPv9MgKEpsFlpzmU//iR58lHR6HjAbJ97garsWPe8ug+FZsAKTQTzPIKUxAPsVzjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
	b=wxZNZAk67+SBuHy27TgrNgajvIthD/Lm80OxnlJidTyGlvsdiuGN3ivHJ0Ly2gFrgc5w
	 utAVRSYe/XP4n8waa7jJLIlNyueFfKX4caxmnV/EnDRCksRG6GU1+ZLPsCl/mgXV0Qyno
	 aKgx61/Z1Rr4eObjrOP8MFGUC36ScfjbeFF9G4Zp0LxlTPYb55H5mjlh+/6Zvg0ocSK0R
	 zjx0JdZx3PeGWH9gNjEcBvLWY3J/nGzo3lwy9soHEgjwFHQtTIns9l8vfc9eapa3Bxkic
	 k4BrytUZ/Puf6m84wNKj1Ct5zQWDKUaI1ztffNvnJ4j7CJVcKUC9WGdYatX/Ox8ltfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YhUYOKDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuhP7dcw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F66F606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F66F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YhUYOKDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuhP7dcw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpkS069097
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Jh6MjKP/i+9sCxo5o8cHpS
	taCdxsyXE2nStZiBYLXgI=; b=YhUYOKDoaEnosvoWay6zusv86k8uRMKYR6/A1K
	jeuMynyi+5kui1OHAD2AN0Zb5U0vFpDD0CajdpqQxwRGj8wzlCEotva+rdfymlt6
	mEBeomTSR38V5N/RDHP9eRy8/VRnqMglhKUwUrSZAa34w+4zChlJ1xk/K6SIcUyo
	a+WOFGmBZhSnNBRNNcgOFhk3Q7nmxWrWGAz/n4rw7KwUfc4FSoajAS7RRsUi+EvO
	zv+hZPNtpQOywrYUv43RowNxUu5mUkSiWlrBavrRBQjhrfdQZjhIp5LZOxjxHyFl
	ClExcrFfcGIPcll/U+ix/BkOSgq+O2bndDzxWBt3868+aRWA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gdpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:48:23 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so2218626eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640503; x=1797245303; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
        b=CuhP7dcwUmhLOYDFxTRy3AA9UQwSxpla7YAm555312Sf/Pbux0hpOg5nImNjOMFLP6
         IN80587Qz3OfbHPEC5GvfM5ll941XY5qFU4SeDzdkxWPvJ2zizX009GFcJgyqmKu3LsK
         kUmeVB/E1VCwzNqdNX9fMHWqaPneFeWW8gFOYSena5sKSutzV7tIF6anI+ud0sm1gtiT
         BLjXADKEscUcflgwDkUQe1bkhPW94DA50NlLA729zpO1RuDpZJMs9xV8k1MyuszGuUb2
         rV5lQPOMZlqinoykIvKbLCGF5MDYrKs7wPgQoSyqB+djMJpfp2rYsPSvtc72ui+0kyo2
         WL2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640503; x=1797245303;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
        b=zpHpAenxcRVZZbD6ZJNDTO5ark/W+QGQ1Kfza9IcrAiaUBVQAqLikIJFtJitDoMr+6
         fjhYOuJww2WkXzkPbWUQOdf14Y7t/moagkFFB42NI0zoA15ThVYFh2w0T7xZH3QYzYB1
         X67a9GOu3jLSFt1YD1PxYRVoWzlsaInszhVokiwvDyqvSiQJdmpv0dZ3jzrrLtKmi/TO
         TXDO4CC84q8T/8bXmwlJYncM72kxJxJzifFnDrqv2KHm+/URen7P+MjdeTjga9dzJEOT
         NlSwqB1HiIDM2B/PSND8Y9M+ELI156lutDBRsa5AIkRyKKMcBmmY54+E2g+sa32ab2i4
         yMnw==
X-Gm-Message-State: AB4q+uF8XeExybZSPqdBPkDWADlqC4Q3hmSo8wB9E6lAc+UaG2oOLuzo
	6Ox7KkHzNFpM1TWhjsqBH0IHsHGOgDVLXk00ndFSdcvchfF6npHF8ilUGXbTouFcSmxy9Mn3FgK
	aRcE65dEVXyoNTD1ujqblSvL0ckQBgCBUSdDqoUo2H4U5t/OBFc/rgcOwVPvjJdohoD7FrfCqAR
	P+
X-Gm-Gg: AZFdTZc1sivRmRUl5swLOHaWuG7h6woSGrvrinn8LAUD7j8EBevwLbrzcUBjKwjnQ0O
	gJsDmWz7DAii+0IzVhJCCFJ+gje43TGpB2pccmVVCFRZoaBLBCRZZuBfNrBvTRJxHcbRq7RaXIH
	tLsrlFg+q5IddAQIu1A87LmcrdfEPfd0Ogn6BSSNhDxnufY4LmLYvibekp+24Uq3d1LyRVULYOd
	wp1U8FuxAyJtC2ZvzPf/E3RMD5IOVrdzk2H/dcd1FFE31xVdJnbbJqLzBPmfvVnsSdh15mPfKUu
	n1UUAKO/tGc66y7e7FaBECEdk54XGhryGDVmQAQCCs+Ig2aeSSOdNtIvwnjuGtCjRzgyPei0omt
	+IKpP2INX9gT+7RIHt+KXnyM0EJGYLP5fjLVz3zb/q+IligZ3yG5N3qFPJlD/Lp5h4CXkoVkJlf
	+16/uTLBc+x22G/8a5qGo1LINFfzGBcUVDHQ0QS3PB9alsyp/sRosMc8iqDdembzKdGlZz9I8nI
	I2A76E=
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr5556681eec.18.1796640502953;
        Mon, 07 Dec 2026 02:48:22 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr5556652eec.18.1796640502443;
        Mon, 07 Dec 2026 02:48:22 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm41054909eec.12.2026.12.07.02.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:48:21 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:18:15 +0530
Subject: [PATCH v3] dt-bindings: usb: qcom,snps-dwc3: Add IPQ9650
 compatible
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
Message-Id: <20261207-ctrl-v3-1-eec6c12cae2c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAO6OFmsC/22OywqDMBBFf0WybiQZ43PV/yhdGB1rQE1NoljEf
 298QDfdDNxhzrmzEotGoSVFsBKDs7JKDz5Et4BUbTm8kKraZwIMEpYBo5UzHU0Yj5HHLJIgiD9
 9G2zUcmgezzMbHCdvc+eSyNIirXTfK1cEAy6O7kYOTJAdaJV12nyON2Z+EFdjfDbOnDJfmyNAz
 jMu6ru2NhynstuloR+HZ4Yfm4O4WKCcNhJriWnCojT+w27b9gXsOcCFDAEAAA==
X-Change-ID: 20260820-ctrl-6015e1503b24
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXwMqwW+PoyshF
 EVCjGS8aTLqFF2Y9CyyQ/VuXUas95SZqbfB+dJtWCdX5DKU7qUaSlhakEQOUNnmmjfJ4pWcTYEI
 2hXUkZgIsylsNrBQqCe9VR1m6eqBlDc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX7MbPl4VjUDmf
 O/7KIrkqCt8+uPQB51VV19Jam6DRoG/MKAY43tWY5wMLDGuPXjxxlHbx7m/R4AWYqp0HV+Wlly5
 0Vgrh76ghw7nvtF4zBIsVYF5jQikKNqW74qbLZvJDe39yF8H3kLrNP/PalmZEDKVCriv0QQl+M3
 n8dl2zk7OXrZOLehoL4mp8Rvg3fdpJ7Y1he4Of++2ivKp9U10dsMhyj4i3LWGZIthsIMGuK+cnc
 qvA0NA1uJl/NTFVVMLrYYMMChAo2GkmUC5j6QGVLTYsQdKPI9CUFm6cswfUHC4yzLvsel7UNOa6
 AdCMarJ2y4vlSh4X6PJonmcHdjYtGspAqPpy30mUnOC5gC5cnE0N9IXa/2EQ5GapjjgYzn1HTkT
 4UJ+zvqetOjbeUprPVwI0YeWdSPsEUfjmZ2n/g2kkc0xR08Mx4yJTceAH5E5U9k17gKdveBnZJW
 +hPbRzO5plCwMT0rXnA==
X-Proofpoint-GUID: DhqJYo8OarQx4MTfEcvUzognybdHM3Y_
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b168ef7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UqCG9HQmAAAA:8 a=10T2-SsU0MHo1Rfz7GwA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: DhqJYo8OarQx4MTfEcvUzognybdHM3Y_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

Add the qcom,ipq9650-dwc3 compatible for the two DWC3 USB controllers found
on IPQ9650, using qcom,snps-dwc3 as the fallback compatible.

One controller is connected to a High-Speed PHY, while the other is
connected to both High-Speed and SuperSpeed PHYs.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Add bindings and dwc3-qcom glue driver changes for adding support to the
two USB controllers present in IPQ9650.
---
Changes in v3:
- No code changes
- Pick R-b Krzysztof
- Rebase to top of tree
- Link to v2: https://lore.kernel.org/r/20260924-ctrl-v2-1-fbedbe760375@oss.qualcomm.com

Changes in v2:
- Rebase to top of tree
- Drop 'usb: dwc3: qcom: Allow the glue layer to pass ref_clk to the core'.
  This will be taken care of the by https://lore.kernel.org/linux-arm-msm/20260906-ipq-flatten-usb-v3-2-13e4e0f63123@outlook.com/
- Add ipq9650 to existing clock constraints instead of new constraints
- Link to v1: https://lore.kernel.org/r/20260825-ctrl-v1-0-609e2291814d@oss.qualcomm.com
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..dcc60562c585 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,ipq8064-dwc3
           - qcom,ipq8074-dwc3
           - qcom,ipq9574-dwc3
+          - qcom,ipq9650-dwc3
           - qcom,kaanapali-dwc3
           - qcom,maili-dwc3
           - qcom,milos-dwc3
@@ -213,6 +214,7 @@ allOf:
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
               - qcom,ipq9574-dwc3
+              - qcom,ipq9650-dwc3
               - qcom,kaanapali-dwc3
               - qcom,maili-dwc3
               - qcom,msm8953-dwc3
@@ -529,6 +531,7 @@ allOf:
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
               - qcom,ipq9574-dwc3
+              - qcom,ipq9650-dwc3
     then:
       properties:
         interrupts:

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20260820-ctrl-6015e1503b24

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

