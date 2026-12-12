Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070439;
	b=ZAI2cr3ptRkjaV078LHZSydy7FNNMgXgtYRD4nAaZ6G+HssaBBpgbUxcg43J2ao3ZDeX
	 oNFCDlK7M7Jr2rIV8wwDCiHzKZ9R3dvT5BaHU70WqxVFcnvGsvs/zlMhuXpjh43o7Whun
	 webcp9uBxXs41BadlY/F73UhVlYVlbUtra4yEQH6kMpeX/KK6uZwZy3j30VmjuuO/I1Ry
	 3mYf4pz3X8aAANs0htC7yrNDcuq1RyuKEicBYBvkhrfIOB/dd310eVuOtwE8PIYVG8P2w
	 xTFNctICOZfizaxbHwJIsUPO178tsa4DZoUhcJojx+sqos5NpqFGshQOmj4n5qvN+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
	b=FA0/6Q4Qidtz4jtYYnhsgtLk6jLTdtax+b0mXF3Gnyg4dXbMLwG0pJ7u/d4pjo95QlsO
	 1/6xjf5AgF2Dy64JTn3sQq/y1DMAStc0DxcDNQYtS5wvaZr/kysgl2CQkm5gjYcsB1u6L
	 nbW793q+IkV17fSkdKCEbCFyswVn3ud2d7x6hvmSW9o+RuC0yRuqrifRz5rOBVbP0IbGh
	 D/lDi3Q1IzN5Ta2XuVd15dxYhxk2vPv5UGIoDBGIMCfy7LM9ToRt8NPpjuwQ915/58TBk
	 0oLzF09pNdkSz8uRRZ113/JamdlKD2YWEoqKw3zK/hlgzdVRUh0HMscKUYc+5jfr6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e9Mw/o2+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wr/ZWUKm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3783606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3783606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9Mw/o2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr/ZWUKm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58WsB1069434
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=; b=e9Mw/o2+Tfro2JxC
	/aUKbzRJbKqrvMNGTilkK+70SqQe2wyQX8/9JUbLD26ukT3DLc7KjLYgWq0pOlql
	I6HQ5/F9UX1dxxhfbPmOexFbL7xHKWG4IiP9kKX479n/q9d6OliJ+5uTTt/jl98+
	Ad8XxrHSWq6hef3/LW0bIGZkNxd0rYTZs/rPpNvmtrj6APIaySt6olwdnufPOOO1
	n8rT4gbfCTiUC7+lJjkbYLWdrfeRHXBhM2xIqW42QfG/Zn6LkJDog+zB1dPLVh6/
	IZeuH1bSbwV7VxmL5hq7NNAz5h6EefjeJGU8qEWzH0G4LH2ZRFCVK0x9TiNXFoTj
	xl1hpw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnrg1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso706731a91.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070437; x=1797675237; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=Wr/ZWUKmlJJYdf+0v4P1e+CM16gXUoNfSogLFu/So5UOwuXG2TVaF+nOFUhw5lDvmC
         WsxN9kK1MV2joiQz5ducQCKKr4PGaT/np8fdmBDW/Lvt8NUAxkPNzi5ePXQHT9VNJ8yV
         RDMQvnI4wHYQniS3boygCKUx//mYJ/+nuI8+L1Z63dY5V2Wn5q4gBzCvcpqbxCv0oejU
         f+nRvQYrKH4RRByNNwQyMZe6BIcaWSOJyI/gc0gyVmumtUw5i+wU18LVLcpm1flqOpHb
         sDux3fsN4EXXD4UGqpJn5Z9XlhfZvhi+2Q2N7nsLbL1tlIGZLehrADWN18nwG2K/UtHy
         nWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070437; x=1797675237;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=uXXwrIZCRJ+m1TZ6p22l0hsz320BLQE6S6CN2fpc1rL/Y76BATbKWV5cKJmwsugfoD
         kUhyqPhx6xxMOEKRJmfz64a/ZJXlCGzZ+sqFXB0Ayv7wjYjO+tcDsuOeAlILdgYiZwut
         AgaaVC62XoCvd0rcDYPEha2u6cxavb9KTnNVhC0DUG0EvYKi1eyboGKeNwQ0Lzt5ljgn
         aeKKCwfh+3bJWH9iNqze9DPgv1R+f0GLahQT1IpPZgzCcz4h8AFEbDGQW+bWnnV3HfeZ
         ObBPw78HPwTbWuIRoiAG3tZ2Aoqi+r2isrRhQ0btnG5/HS6xeKY1Cpyxk1GWYXymtYm5
         4wQg==
X-Forwarded-Encrypted: i=1; AL+hErFMIMmfhG6fYSPMXAfiTVBYtnSItkeh+3Ycc1hQ/WOhhvt2T6b8O6uFckzxDJ7T0U2INwPZ9WgufIh/zkcB@vger.kernel.org
X-Gm-Message-State: AB4q+uHSiFWEW2kzjp2AUjPTwQWEIEZDG0MTo9cSyh1h3GERjDn5j6pv
	F9A7XpyLNQ0r+XpwhXUTzO8GyNbA40pdCcE05Q3YDs9gW+/GwSWVSZxYBOosnxJmxm5wcKDcF0p
	ReHM+tr31RF4UEEo9nYdRjTzQGrNFxMZbeyESAE+ZUdRExvuHJ6K1kFOKu+OCknBBq5K/+jejF2
	7W
X-Gm-Gg: AZFdTZf7FZYQzqyvhq2NMPioLlMNCS1B8VIv6plvqkBbTh58dzVVK8VNj1qZhN6712M
	J2j+trQ0j81KNBgz+eZxLF7eojoL4uwOSOH2eyL91Tacm45ZhaoQuMqRKTvbQ5gxRKXbW38HGKy
	Ql24kZdwZqmF7nzTSgEJz/xB1cuOG8GR9adT4XLwaTFIx0zCwnDmlL+sVADGe2AQ9/I3PaaShul
	uaswis+kTT9WYHdAfxKMeg0aPJjdCgtRB2j8ucS9v/y3fhJcY2pLfdNB+VoU5OjSCk9bmqi+j8O
	JCkNBxfs/050l530LMBXHFEmwRDkggBGa3nveCnxP2xAMKSXuVQWrb9oEvWEFfXdyk47aCTyx1l
	OpnF8e0IsoiOwd7HMSxjpLtWIYw76EGQqavRjW78dFufqzP9HqP7JrHHnitogOKLjPhpbbQn/IO
	jG0Ds7Hb5aICP0z9hADmir
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269067a91.67.1797070437122;
        Sat, 12 Dec 2026 02:13:57 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269055a91.67.1797070436677;
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:22 +0530
Subject: [PATCH v5 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261212-shikra_audio_dts-v5-5-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070411; l=732;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=eQTD/pgX990viq2gPl/xVnUZArWCMYYI2vE4WLHyhAI=;
 b=62b90I3EkjKlQPhU8UR6VNK6IIWKwj/xtv3OMq62vsSm/zb0Nm7VRAKP+esa4Gci4+DUVe3al
 Epd7Y0wXHGPDnyR8G4cMkfLninIVfNpkzXGI7EDk/pILAfR9MprWO93
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX+krY6MkNDso1
 ldVw0oMNro/qxptL957urh467VJXry7ccnTFZfqfFHyGs4KDwuxQrVXwTQGT/CARIL6pKgKKj5y
 d7pI3SqCxGUYjhuHmcpJIToDJH+ibRbDM9w4lunMfhJXuJMlcnkxZA4Rch3Fsw/bvpOXx6QO6Ms
 MMqdIt7ORfFN96f20aNd0CR1iP0DmhmwmsXt8xkIylFvmqqFKHqZ2Ht7E5x7qeVf5AXhTnsDsEh
 PKGFMRainkWK3dgR0z4PncqXvwdUpby1s892GSxt+rRKwxLECFkZog0F7SOAtwlXTgTuYlLYCbX
 nYtTIYD3NnPukdBZecIvHQvbBbFlA/dBA/jlP9PtVOBuRbUhsRVQdZ6VcbaRQEowPKA7Hy+enVe
 HaBClWvhbMcITRZEByVPHl3u8HZU9KJH9Fj6Nb2yHHInnKaQrhD+YkDhx0WV/Lo6CmZjfkFonrb
 lYyYNSgb6t+6u0S64qw==
X-Proofpoint-GUID: qDQWrvj_8dt90EGKlbTgDq-e3Hv6yH_w
X-Proofpoint-ORIG-GUID: qDQWrvj_8dt90EGKlbTgDq-e3Hv6yH_w
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d1e66 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=i4l17eOepy-WKVuA_Y0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXxJAlytHLzvh4
 noXqME7x1hL7ugBz+u9fJjw6HijGV9c+WJ1EGEfq0ccgnH4ZPITfUYmW55M3WFNBTgKdedUhAoU
 AE6LhNJk8QDjny5U9B9S/jsEpB/ECJU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..c0669a2dc13e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1127,6 +1127,7 @@ CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_APQ8016_SBC=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m

-- 
2.34.1

