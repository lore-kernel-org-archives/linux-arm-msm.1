Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407278;
	b=0oQRRo4ertXCrUVkuBljZ2oZqiHk0N49SX604YTLvqlOU5AAWzQ6AdbB6tIU09N0mYx3
	 GYNGdbnboSxUw0J9Cjdite2FeNbVYt1eQjJylIYTmavGsWLsxgo04DQSNABwAgl20DlkV
	 z1l2T/jI7oWpD3UGNhCN+jLF493O5FHKzyxktDEBXC1VyBDT02d969/v+juEAPEVNihSZ
	 dNdayZMMFJ/yu8M9iatR0ohne9Yv4B6Nj7bRpeOJBed324YbrqZ9LYP2HQN/crgE3lOG6
	 lt2mpT8lmNvQ30KhcDm8Y7wEnP3LQRpUFBwexKrX+WdIJpNk4VY3EfVsMy5yF/sL99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
	b=h0uEQ3jxSRlggLNp6RqTZFYe804PeeJPnzV0gh3HsC9MPPAcpujMHi1Sbpxg46ZsiV28
	 YqtrBudVEh0nqDJ1tLRNaUwZFzLDJ18Pyb5zZ0U9pTDEC/OAh4Yh/QyX9NCDZ5Cs0GGYJ
	 OgQrlbHPi5F2a8/BvqhEKePAQvjY1n2BpP1At0oNMsCKAjs5MFY4XxqmqKORHcZ414KXw
	 MkdmP0oICazJzaftXcelSgQWg136HWAmBjWO8KweLqWPsawoXg5TdTBdk0y+YqQm184Mk
	 BmzcJJ0k9YTiepERJdZI9JjQGJ/EqOj7Zhhd8HPwln/4mT46emtKSgtHhT4o8FrikYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GSrVYGMu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpBZ+49W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42118606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GSrVYGMu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpBZ+49W
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rpQC2956668
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v7QmHzzQIYi
	K5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=; b=GSrVYGMu0YBHCmH9erwlUTtpn0R
	adgKdnF+6AIAHMe8v8rWo9xYZOy37e5wbdqpB84OFv72EuA/eE9x0BZ+SoiD6YZw
	6oBkyOA3VQMVaypELG5eWf1uh1H90kK2LMGkCNq8tdzzDzKtYizyxQqmtO70wUvj
	gubomtKlZPWpScfOfTL8z7V1rSoMIE3Oc/N4l73GJfUm5paQm/KVQB4OV7gRxKhm
	6jrWTmiBNkiJJs6gU+2l/f/1m6boWvprwe+93gaMUbOn2K0MOvcko/Ez4eJ1xYmX
	FbMAEYlN2zeo8sHFJztBg0vQMbZFQutpK0Q3sFYXlrzC0+n9Z0xHhUt31QA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs19m9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:57 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b527d26aso50865a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407276; x=1798012076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
        b=EpBZ+49WvC3DvGx89RIAN39ZKTALh0CNyEhBiWoN1RnpxYCzcP0bkszJPlUVayOdOC
         LSDQt0m/gb+9hxAtLDeKMY5m0nWn9JKaRRHMHqlMHZb2jOfzzoXtbCYqdTw3RzxBkowB
         o34lYCiS+XmJ2uX965p0LZafahfUNy5lZ/5OlgFgRXwsLpD3cHVXx1RJlcKxfypQKXAa
         398gBMRei661Vc5iugPSve5G2Lv+k550aYPADiAi0mo4UsAeAvPrK9XpD5GdvCOfJfnn
         Rf7SCaoCFX/r+lNKS97bqvT22D9l6HRnIf0UcZ+c9UhtPJ8pDfHrnL3vsB7y8SeLIMZx
         d2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407276; x=1798012076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7QmHzzQIYiK5aH6n6DvxfcfHSAaEFmT9g5NbMc6At0=;
        b=XPVKq84WVVhosh8oHe6j45pHJsO19p+8AxjJPNG4iakmOWzyriUFGhBm8gG5Utwc0x
         0W+PQSC6XkhtLJpl9SeRyPOqOmEHx6strjEO/KEDJ5XlCzLydmB2Xr9h2i68pbkKHih7
         0CsK/Kfu0Euencv4+ndDRf0frXxytx/db7vV+Wo0W8h+ik3w7MbbLIEHZAp7xj1W1uBm
         HEgFjppwXImyq6NIdcm/yq/to7S4e85xKkN3XI4Cia+QvdlJksejZ7Uwh3/6natUJ7Qs
         ZAGOjumCvTYnnjPCakfZC6mE6qdOCmUwiLzX/vWXK6Ozq91z1j59v2K53sNZnPjLmg3V
         YB+w==
X-Gm-Message-State: AB4q+uHbM/CIPX3GgKZEI+yTedNiDnJMDYCc6EBHjSIKTmA2coGNpFjS
	iBqLWGHmb/acnlf5DqxK0UDLSzL2n1BvEtUcGJ9HbimpphoYZsXTWDf9xdfrjplnnEwCjsVMwFY
	TlCDkiUhodtxcg5evB2zdBiZr+oTrWhexkkRJVq72lvzR6oA8LUS9/DNuPvISs2agXzYF
X-Gm-Gg: AZFdTZcb3QDiw9qX0OJ86w0LL+BEfoxpt1W/vdY1sEx41sDdsHSc8nNJ3zJVXTpnasK
	87PxbCDHIJ2p47nb5VqStPzV+40+ApQhowyob6Hvd3Iw3vkr6U4EM568Wkwi1Q3qf2x2FJ2xg31
	rfapY0c6KR56eCtYA3d5pVFUyBUhnA+Z+okADotcqYDappyajK8h4jW6TPm5hGi9kJk9+JM7arF
	TE5J0LtAOljI7a04WMN43fapwZC/JdPRGft2fTktRG2JGh12PYLdUku7ya/KFg3GWTutcj+1Zag
	Jgm/FZmL8NParGVKBLGRs5/54DH0BBZDWzy1kLmISWM3+ebNEaaDVbRyk7UlHV4skwePFxElaNe
	PsnodaNbHlpHxvbaK0ZsIecxfZTpf/neHUCtj29C2uOuclddSsA3BTdz0k6JWg6ANnXkrLwN65+
	hv8uUaJ4ueD/4p9FLpdSzBPolR8QJRSoRCpm3CvsZIjwEw/YYeyFmzN8g4B3PrU/M8XcftWaFQR
	lJ7Pw==
X-Received: by 2002:a17:903:1b4e:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f51f201d60mr27589165ad.0.1797407276165;
        Tue, 15 Dec 2026 23:47:56 -0800 (PST)
X-Received: by 2002:a17:903:1b4e:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f51f201d60mr27588875ad.0.1797407275679;
        Tue, 15 Dec 2026 23:47:55 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:47:55 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 1/2] dt-bindings: firmware: qcom,scm: Allow memory-region on QCS8300
Date: Wed, 16 Dec 2026 13:17:42 +0530
Message-Id: <afef11834781a61e4492ff870be4633f623c8c92.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22422d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=GU0-10KkNdabXtDgNSsA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: ms1U-VMxQGICbaVRsjS7-FsBRKtjWHAi
X-Proofpoint-GUID: ms1U-VMxQGICbaVRsjS7-FsBRKtjWHAi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXzK2irKx12bBK
 09aRQJnv9IdqKmdUPXByj9OhcBjYHkmVgkujPyso0CkGYGyweok+IGVrlHxxm1YmZMaJbpxhC7a
 12EIQ2oTH2a+8CdbFRO8iuEA1rnGL4E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8sFnP5D7UYjt
 yPVJBIF7+lSnSV2sXAGomAnnUaJfks2pLO/Xi9mQQT0Pg2u2/IbPb4M3/LBXjGtaJh8JkGJOCkC
 kJmM8/uuNgP7mzqJi9YE2AnGRJbsCGeAQY/14Wizeq/UJUvnRU0dOF2L2h2dTfmrJi8cXiYiaMW
 PIPJ2CDDNPHKeQ6WSsEY/qucKIpK0I5YzJ5ysSY3umZnMK5UgBDoDMazdW6vhR0ojotw9NzOA51
 QzloQ1D4LJUBtY+8wedcK1iZjXp3CeNHt9sfoBmp3fsiloGUZnfjtvZIaYLRT7ABAhy9uAf/4K2
 RfQDEABQPGOTgs10J2OhA5Q9APXdcZGSZtDojrO8QbqBgM1Ox2I7BMDd25J//Er3qC8vIU/Dv0W
 B4By8j6ptAOnMXzoIG6YcSH+be56cnlq9aNYJGAXiJ2r7K54bAcBjEeEMVfEeqgFEpsE5OjrUjq
 FGmxN5votmuSBohHg9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

On the Monaco GearVM variant, the firmware reserves a memory region for
the shared memory bridge to TrustZone, and the SCM device needs to be
pointed at it.

Allow memory-region for qcom,scm-qcs8300 as well.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index c77210732802..bbb223ddfc4d 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -245,6 +245,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,scm-qcs8300
                 - qcom,scm-sa8255p
                 - qcom,scm-sa8775p
     then:
-- 
2.34.1

