Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986704;
	b=twmb+SJQZqA56Cw0sd3qsA60ez7puoSuC7DkSgxZtw0Wc6DZ1/OJ9JMac57iDBC706Fg
	 z+DgEwvg/imqlJRSuOcgdsDLDkhDXpfZzLozjmni1Fl06TAR6Os8ci4lYbjXYM5CCDCXg
	 UlJMJAryjURzZ1DMKZY28A1UD1KO0ywoA9j1p546HGSld5g+f73y0jAK41nvXBxWTQS7N
	 mUhVbkL7i2oL0Mp6/uk7pqL27Z25rjBO5aBGy3BIjpzsu40Q1GtaVgftlARk1a2xUuEt2
	 g6GDIvvwSOi7pk5hP2zqmJm0N26m3dh354T7szl2Vgg+bS8e6OTf6ToVMw/zUe17uxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
	b=I84U+J0f5wMZjRMZKJE7eeuUdGZ7a8yhh4RwREnJUNRCNGDYmHL7F45eOyoRaZjflt96
	 QX8WHrPcNCXMjeqYn0KDjYLPH0NVL2GV6qzT+/fd6ElYz80QYfcQwU7OdkAuwUadGr5CW
	 Rk6YVfJfJnHUZihLJ+Ih/2WY3s496mLQgP0il4w/t7Vb2PbQHIyi9Jy5KUFQ9t1TePp/R
	 E4/hP7kFzzaquUvk6pLU77ASVcAvbCHoqeD5I4m4Hs1mzUuqMAyvjQ0/1oImsGTWxkhfW
	 VQOcRm0vsySdCqbaeOOR+IrKJ4rkU2J9SMV5qzNEm2r/dc14iyblkF1HeKEggToSYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB53E606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB53E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5lB1483855
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=; b=Oy51CGFZOQnmfNKn
	4W+E27s2XxLl68Z2zGzeZbRy01zAhyt0uVlPwvUHMIHjLeXQZu50SQYRbzZKepbR
	xp68LiJzLCerfCB2ip+TjvbAe7RFrTrpArJIXecWl5BKxlQ2kcWxCLki5R0vsH/j
	/KRCiL7V0Q/hkwjIwlcM0RayrPoI8FeG5FX1U4RqN7X1JcNPgdTtGQLux/EpXf1k
	TWknEgPOsN9GaMG6EAGIi5b/UUIegYTYPDDTFaIvDeJqat0mjW6UnNZF0jqMiS2v
	/edAjXi3TbbIAYizPoKlKdt8y/aD5d5P7Z8+ddaLlOSz6u/BfleTKwfaoJa92KCO
	Fq8vpQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgy8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a09fdso952636d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986702; x=1797591502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=hvrNh+NeTo1xtCTO4Nk/Fu2ThxHcemWtan1dFeAHDphcQQ/meO7leNDAb5pkb7TK5G
         S2GJUbYsSNeMEADVRMVZ1J6FvyqvGuSbr3TSyd3XNoMI+yfOb1HCZIgkrmG+oj5p148w
         UDa2GlBBClqFC3+WpQwlY7+eeSYleTpwoEK6JTkuLF1tH0X40Ytny5zbVMTBX/HgcIy9
         lxSgnmZbbXAvQ/a19CRXNGK5JbBHLKx6qcuDR0qxOTuDLDcVlck1E2GF43IE8LlasHp1
         fkjjJiu1oQZIiZqJiUyqMQsWP40Ao0VDGjxzQvfdEhuEpduNoaUTvp8f5ZSJ61niCySN
         bFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986702; x=1797591502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=RWpQ3dC251v82ZT09ZZ1wG84BFuJk80+pdDG1GmU4hf6oGbsytzwrxP25BdzkLYceS
         HdsS7bMRcj7nXKJDjm2d6VmKJYVAOWpIfZno4v7SN17OitblFS99+OBw9ZtPZWGdJ1pn
         THrOR34gNMQ/89gelwKYLFvc0pM98mMrk2P5bsrBIAMlvpM+zYDpSCNlFHuTqdpkI90m
         PpaMygUWBsEzZW0PWc/uVrrFXxVBUo8Dv93oCL8tm/jkWtUu5yU2hvewKL+Lc4FzN38C
         r2E1X8Ug/eopPPcQXsY3WZPyl83hIDGN1gVO2iIW4oVhOgLV8gdopB++DLEsqDOS1Yf+
         Wv7w==
X-Gm-Message-State: AB4q+uFyQpjmht0/53gYexEj/aJAylPC7Bg+3f5n9iQYRrHh3C+rQXGh
	bCqB0Ilmp3f/767ssjId2QrubML2QA0eg56IKJNZTVfbkKmybJSBbFhrQC7Hv+NUFMWzw5kFRYE
	SmyhQvFdVT0i4fIagEEkhm3CFdz+5Pxu6CLxMRXQ0wiqyGdmvyydk5ryXgazO2JmUJJGt
X-Gm-Gg: AZFdTZf0x4ikZhYaEGNGPidtDmHbevrQ0M0voyrADibgrli5kn+XCWcwjj+m32dsaho
	v07b8TSPRqNOCv9aeaBkStSkNBxqYloGgF13ohBihRWQoL6cYqs+qgDXmODmg6Pn+drRdgyNDfz
	vsdlrdfDzkLNHiUdg0Y4X8ckWlP7xoCIlmH9yZORRMEQmeS4hz89HuQTFRts2OVCgpURgO7XdwM
	nKanRza8fZM9M/c/Kh7zbgRebkYDEi2e5QMWLWpE27jwAcnLjTxatHM0WpLscbum73Wf7rDgwwD
	EeP+w9+Zyc/VUYj7vvV+Zwj1Rciin1DY8d2U9ihZoum+W4PVCtF/iN2C5L57YR5Im8MX0bhoRbY
	WhMPWd8iAmcwbJINQKtFCYk/CFkRAKOFQwTVnP9FSD4We2qL3uEAMw36CyUz0//6jk5ua1UQ=
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398776d6.4.1796986701755;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398316d6.4.1796986701332;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab174esm68866066b.65.2026.12.11.02.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <891145b1-3048-4d17-acbb-d0adf85f2879@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:18 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: adVIu5SiiCC1UObi34OXIzniOZcBmV-s
X-Proofpoint-ORIG-GUID: adVIu5SiiCC1UObi34OXIzniOZcBmV-s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXzUGAvNfeOWPr
 zXM2C85hYbEIA07Je0kUBzFXXSqKRs1aSoR9u/Hq2y4qlivMJy2ejQ1RGN9eCvI6iJBYaHGQYQW
 LnjPnC+PxY1/NXLcNdoZUpr7WLRYZXXBV/y5tIgCX7ePMZAXCKDV3nPKzeDvJ6bTkEgQAvt/v0P
 ycgwfsz5xmXX1LvmICZtR44mMKKB16oXj5VX1YIpa7KsABPyLaZJE4Kd1dB2lexyv+ewRW5+pwQ
 5B6GcQvBqlmHaUtpQLaKqmIs0LnJxgh9VHV9E/m/DAGeHQP2QcW5LiLjpLRH0grhp2wY+FBi8EC
 DuvtCoEIbGkW0I2e5LR0pdzbY3i3wbGJ/UmH8UmWjsalGDI0nB6vIsz0sHBfIOXxE9761tRUD9N
 7hQS0YVlxZg70O7Dsd9Msfxw1FvoLoTsCwyMgxsh7d3ihZmthMnY4Hu7LAHmSVerbpZU6GfkD+m
 B4Sy/QtcJatUKcNXcjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0w0G1papzJQ3
 +WrmV+OOYQS9uqVCY38KYxGwpuz0R6rCG/4AnCGreeq+VzfskXkW2dDChRGQrJzxjrTcsZL3HhJ
 r8wo6G9nJ4dcXzIfCTzqZLoip9b9qoU=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd74e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Z6aSvY0GZWINIaTATK4A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
> regulators it already describes, but their SPMI nodes stay disabled as
> in pm8550vs.dtsi, so their temperature alarms and the thermal zones
> that use them are not registered. Enable them, as the QRD does.
> 
> With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
> the pm8550vs-{c,d,e,g}-thermal zones report their temperature.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
