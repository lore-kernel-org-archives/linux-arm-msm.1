Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016351;
	b=FoV3JLZMkJjA4BTKOteJ2Gz53IKwZ3ZEpLhP+G49TQXZtW9nM7cOIc2SIak/GoF3HW4I
	 snH1LwrjfY6vdZqY/CbXt+Z3UpQVrOz9i6Wkad+h9LfCL8Efsj2imB5s5k5rQxl1N0BlT
	 r3XJ0g3IAsMbeRjvgyhI+snYvzgpc1OwgHEM9OBBRQ1ecLiDC7cjfxNos3gcyVGCxRILa
	 QEGlmGhDE2JsvBRpAoJKINe6P2VgZLV5DW8Dt7yR5N1Yn65G4QgZ9dHWMmR83Iiglqlxc
	 w9Z7HHwCK3Ycg9aWFUZrzE3gRULRj8T8vNMNMXOPhHtSyulUnPvzeuMCDu4TWk9FzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
	b=FfT/cHjS+xRH7vVVzySK0CS2m8U0IrpG/mxm7dttJG8rcenLB/ALn5/IICNl/xNsv20i
	 fS8vV6z0lH9Qc9L89YTPj63Nz3T49RfBdaiFt+uGNduTeJYA84vSphhVbFzEPxr7tXPuH
	 XVDQLw+Z5YW3Pg1XD11LOi/UIf5xxcFr4mdZj9Jp57KVQQ/DacL+uHppeIWy352R66cwt
	 d4dCC1CoK9cwKwSDH84Wr0+uj62ez5SqU5Ez6LWbX8pgZMr9IPPutBOoFqMweWFzCLkyo
	 xuqT8jdIFk8DKCdaJbmKkTHDKiW9V99fVLUr46GbqXzABK7oGdaA0LjUqn8Tq436Y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e10Xl/f3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A86606A68E
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A86606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e10Xl/f3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pR9D2805185
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=; b=A2q0Xza+xN4vOv4/
	YCt3YtfM1n0cPYZLElJe1KpVoDtodsQHxTHXP52ER0ZUiOm8+Cs7rcjWf9FQgPDR
	qmrWUj8GVAfFypPVrrp48e6yi9sgMsfTL7Yl/g8oK6T1jaV5p1LdZBQ4rL3aZmwA
	55k6C5UUaO9WOAv6T/oN14Nc9TxFdY5jOb7fyvfNgKaPYw+OJkWDATLNSDidUN03
	0FzPThb6BZMkPDgQ0qH2K8H9+p84Kb9NrEtpYIdpX2ZGm1AMiHAOSJBZux+tGpUV
	KwkiIFyr6n/ZgOf7mtwm18FkK87R9WSa46un44MUlbJBPlCoZ5Q6YtqOMJx/uOpK
	gt12ug==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s2ye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso20239285ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016350; x=1798621150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=e10Xl/f32uqdItdrC8Ld5sVqG56RTFHFzhHW7Np8nSNW0v40pFVgTzg1zeXsSsQtkF
         wgxGax9vv2XqQNfwI6SeOHVPovoH39IPLf8q0gJTBMOlOSIC96BY4Hg+7Ez/DmXu17CB
         KR4iR5y1FrfM4fN5i1l/NQtcR6wUozXjoVgX6l/NcomeLJWPhHSin/Sf8HMKJUtv4l1D
         8Fpr5nEIv6zX0VHkqK4vV3q4tht1nuCYpD2P8m8ckWjzhwDDwbV/EghHllL1NG85EtVR
         drGdCmGDeLA4mFpTKl5npz9uO+/LNyqW4z+v/xN3olGP2u/WtB65E1cvHxJOxMmXGwwa
         4EIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016350; x=1798621150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=f9p/seKlwkfWeNK3ukP+eorWTh9BXPj1GIqitm7ALSqELS5EvrM9gJf/UqmC8Ddzqs
         qw4+tAYDGIYRRMiHeIwzcAGUOaz5ACP8+cxKuNAK1Q0hLYi+7Cy6b1g9XaSeLDDzfc5K
         bQh7gkJUSYkrRl0jQ9PGYCJm2+JRmQtgt45GqBn0Mj2CB1ToCFci5ziU2/BtbYhbM311
         zrHY7QmE/LjNnUPqOnxEHeZ5E6kiM+RquslJPGh0HVTbr/w1GnijeqwXr2jAb2UUcQsc
         SyPds1r4gLtHBAY4UTOEwGimcDQc1NJroZ27bu8Ah7WWjnoElXGnzNRuNUVkKgJ/K2j/
         uEMw==
X-Forwarded-Encrypted: i=1; AL+hErHLQECCJ5ea3FtbyzFBHUlKp2w1Pnt0wcxkovFPvz2HK2qHQg5uQqpozWy+z0BXijY9As5kLn2Cluec8fKH@vger.kernel.org
X-Gm-Message-State: AB4q+uGuBviPVIyeTeC17ITMQzT3sRQd4mp2epMxR2tEsHyvz69pax6c
	jzwRRx6rDx129Yw1uMktoyWMeonRO9EymOwglxx10NofJMYqq1qRdtIkjN4nhu5xcGV6AsnKn8H
	WgMRYjblcrQbc50S9sHDLjCimtCocDP4sUcf90jHjPEYMaiUL97jlpLyEeUDtjvlZDgtx
X-Gm-Gg: AZFdTZcSK18qMa/RfHDiROQzijOC65nyzUU+R/v7qT/3ymwMWVQhrE6WtmNOy/zaD9N
	0g1kh/V6RyRHKeePsL9PGJvlMgwCj556K7kReJU+Xwp9JE8Z8Ge4AHhYO1h5Y5kYpbFqdrTP6+r
	ggpiFxbWiDYkmNLzpt52ez47GyVy6XlggueBz6kTLV0F5KDeX3XK1RBQPs3/CyWD0dwIZDr9aJi
	to1WL5faCxDcvBQEutMtiIYBPsIuu+2vOhowxw7Jsd2wzX4R0d29nGL+Nej0R+5VkaUE1/wW1tm
	jpRv4eUwYroPlLhF3FW5S+4VmRDfF7V1ExFafCYRrY7UpIZrBzGT5kT8c5Iwceck7u8LyJtpXaI
	/Jllw6P14He0ShBNAlRaI0whm+1ZpJ9+znLCJfJVGSuZuZcQY83UoC3s+BXIAIoD5D+P0AUJqfY
	l/B4tAnC2DphNOdCkyu50Wzy2vRFsBo5xK49gwMTRNQEjeJP/D+g==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253605ad.23.1798016349607;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253425ad.23.1798016349143;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:08 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:07 +0800
Subject: [PATCH 6/9] arm64: dts: qcom: kodiak: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-6-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1235;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=1yhf8QC7o8tlNADRSdAQXsqSxsdgzORWMT20EgHDgZ4=;
 b=jee2VO6dvXVfQtf6ESIAbfswnUwk6mvQtoasHbgoMy5KQgk0onTTVQQOSgZR8bnqf3Ux0r9zL
 ICN8rcNiyL7DOhbCj66W+5/uzVyCNZSKTkBDF4+Ql+b5cPto/YdWrGF
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX4BW7wV9d2b9M
 dPL4WQ6zODXAEP3/TtiJYCu2tllAg1zhuy/dCSg9H+TuVab/BFAr6jpriuMUZUcPA41dO2NHfNq
 7J939Qni1/+AjAocn5NQMDW7/ggLFEdFrmDF7mkKOKOPrPGf4Rpc6WNBFEbRJbKsdW7KqEgqXIS
 AIfJCH/+7whO31oboCHAVFB8HSYi5M4qR8A/2XePl8GctaeGZQPZJQtW6zsPKD0C26dZVtwZ5jK
 +ekcF8mj5+9Co+4j+Or7a4rEsoyDRfzeytAo2jFYtGMRVQUP5HiI6Dc9Zc0LcTIkX8LfY4ZyP8K
 Gww71u29MH3TV8GAGU+e9SnzHICVzkvulBOaCU1mDY4wbb4cBioxXo0YHQDK3Rt3AfIOg3f/mgT
 IFuj/bl9OiKFail9LGimf9gaes3OI7wTAKJ2tc7/x+NhHc01U9F5FkANTn1h87m98hwe3SPaYE4
 VCiqhZZMYTRiWddtlSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+a/vVTkoab0r
 mRQAskOZvSBMPtD3atlEb5zQOQ0vFRPZC1AMVRAMxXJnSC/7+8su1N4cueloYBRx3GsuH6OpJQb
 0ccEyD0MurYA9PS6scJfA7pnr+Y1LHs=
X-Proofpoint-GUID: d40wa1WZRyYagpO44rg49rHI0iDuQZoR
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b8d5e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_ihAXnlH0_1w6S6cXgUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: d40wa1WZRyYagpO44rg49rHI0iDuQZoR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kodiak firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..f15a9f71e94d 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -6797,6 +6797,13 @@ ipa_modem_tables: modem-tables@3000 {
 				reg = <0x3000 0x2000>;
 			};
 
+			dump-table-sram@5010 {
+				compatible = "qcom,kodiak-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x5010 0x8>,
+				      <0x5734 0x8>;
+			};
+
 			pil-reloc@594c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x594c 0xc8>;

-- 
2.43.0

