Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990040;
	b=IP1D/X6S2IH5LkKRe9f6Eb7QhN2GdKdJXblLyEAfB5XARHELnZ3w1ZBYXIkanWxod7N9
	 xnE0OdNOD4JZHhsAX2D2nEhd61mzIdYDBsrseKy28S+KDnrdhiBgrl1zZrQpnHeX9ihY4
	 mwmCN8YH6etrL6qr+Flka20smcNi97NDvZqhoJyZ1iBynStL6P8wLslJS6nNqArh9SrRD
	 4L9Pt4VzUeBigFQtHJq4Gn/XUnHGk3r+jpRIuxeQ2Glp/gQO9KGDXp/y3Oa7bJ8v5LDic
	 oFBgSatpYM72Wq5BHJeTlckexjHEtIECsWTBUyFrqUJwmgxWj93oB6F8NqGa0WGjE4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
	b=ZjNTl5rJZSjbXooAyaGz6K2UCVW5TgAYNCOXnlBRY++P7IAjNn+z0i+2hSb5wUp754b+
	 1QR+qhQgiv6TgXLpaGfhWR56A3kpUWKYFJeJURFW8qf90AENKeL0Hd3cOFMmVu3P+0kaM
	 siCbb1CyORWJCydf0Sj9agrS8rXFXeREcoaQAY3z2kmFc1mFcimGEcHaLcgDUl4I6XMYm
	 nP1DhyVSWWGPmgXxbTi27a+zzuDKaGhdIv/wUq6tBw2ngUVxpRTVzH62K+OYwZd3rLb/W
	 EKgznFHeNHlFtNgTPGyJyIDIItqqwC3ewCV6ViS3nq4f6msr/TzGUvbx/VCz3oc3r3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC002606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC002606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWo03513085
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=; b=cnEUpQ4p/CEfn8wc
	OR11rQcRG0prVeRI0Gh1JD2+mlTs+MEFAACVlS+XNq4WCWB+76mF9Qz3J78mwL8Q
	uUYrmQr50Yy9QBnNYZXsRbx0qdnb7siLb4lpCALToN9s55ZmG2HQSLezRX4CF6vH
	3Z21H99xH1IiG+24CvGqRCTOqv54xj8gHLNe3WnG08dkKcbWV4vQmcq4LJIKTWaX
	umG8UJ/arPIx3kRp8xiDq0ZN/emxbsYB0tKYLT8Ri3ubGDg8biDY8/lao5FpKZ+p
	NkwLLvG4qbDs/8cmkKwFH42+Ak0exdCCw9oqJGpfQETLDQjV0herIkHvtHeCRqRg
	ed2xxg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb4yc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:53:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so2134471cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990038; x=1797594838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=N1CjChRwGgBJpML5mgWmgRRoR5aCNZAfE6P3MBm/3j/b018GPaU/2KDmmlL5gB/mxr
         eFFIXhid8Us6Y/8xlPHuok0lHVu4uoqUt0zdT5bxIk3/Dc/YbfokWuZG2KVcsDMoUUxc
         /qYzle73jLoAF+zBD6gKZcp3C+afrDoW4FLg1mAAO6ZxZ+dCn7KhFSFEGJJoCU78gUc7
         a/J5lEaxXlgqoD48WzApwL19VYwiqnyFq9CJGbaLAryqDqmj4JKb/1yx03WXI0R6IaZ9
         PaULp9piSI4k20dSDt1Ioz1/r62ZogXWcIziSiZqfv0SgVJe9HgIw7HbU9eDb/Vr+XUg
         KBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990038; x=1797594838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=INWeUPinNA5zkqm2b20J9Hlc6SZsWpCKQGZCxx7O2GI11HO/d47XD0GYXKa7oFf2xk
         Qg3p/EaaX1jwEjATgDxb9G/fp9DNUrAopXflipTkmiJ6sGnRmue0Hg0iSQoqZbn0o+sj
         vARB0APjAiT8fwu19TtdMENIF3hc2wPx3Y9PVRUYTjWm48m9VVDZpsM/227IQ6ETG2ky
         UrDwbhRG3SIZN2MGsH+n34BQwm/m/MVXmwJ0lJ8t5N/UIyoacyXLbhI3Y6O6a+Hzehyf
         U+SNAOnMXgGVAFLBb0A/4SEScIGegepNLypS4Cf90TtxcRzLxi8743v4THhXvSFq2O+D
         srRQ==
X-Forwarded-Encrypted: i=1; AL+hErGJrSxt2uiEcJHnET2Id/o/DF1+uOmvC+ACr0O7q3etm2q/3ikpuLTdHadDkBLrfosTsFRnolDgv2n22IB2@vger.kernel.org
X-Gm-Message-State: APuU4Z+rahLZLVWsAmoKpP5HuvnHCVjAA1UlI3qPT5G2Jfa5am1yzLT4
	gBwAMW3e5FLrFNG0hjdiFFQaJ+aHxtTZhpBQmPd6dFLxvry4os10Cw5VOTEfd3j6irrgLOIR/p9
	HBWYQLTD3wcvcMzzW2wsRzxUin7URhsvsvdddUJ66cXXDWvkTKuFcA02tpK4/LvtSUjx1
X-Gm-Gg: AZFdTZfqqef8IL5yCk+Ob25E6ZiFQ1dJJ0n6drpx2VQewSQR5JkoXVyKEcv1H03vhBi
	6AB91EwrKVr2sTrZfSVovSuJhFPHV2HthzGJBr8H8g0iK/0VpyZhHElO7ANA9tzloIwQOK9nlAB
	KgAJavbPInnjUdzsJrOpWWiRs0/8VxzaMbucmBHqPrVWuCzrIImWHcxFTNGIVgUtwJ3UAZJfppu
	tcqzp0S5A/eI7G1cfyQTupKfXCRNSetOG6/2EoTkvtj/7G+PA4V5O0XwcwaOcuU0oyU7fM+Wyuy
	pwbHsJ8MQq6YtS1aE5E5w5xmZSiRBizRjg86NqmsXZoilVDO00SKVHJW5bnWz6pfK1CogJqOpXB
	lwaJOZsU1lpZ9A3GsGmDnLZpI7xtj8z+wtcQ3IRdxLAzWz6Hpb+FFvxSGJxS8vwcoc98tU2I=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376611cf.5.1796990038086;
        Fri, 11 Dec 2026 03:53:58 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376131cf.5.1796990037490;
        Fri, 11 Dec 2026 03:53:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm71609266b.81.2026.12.11.03.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:56 -0800 (PST)
Message-ID: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:53 +0100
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2_tMDXvoFgbceWyknJ2OsNYCZupECEBl
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1be456 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=3WJdT_42VTS1f28lB-UA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 2_tMDXvoFgbceWyknJ2OsNYCZupECEBl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX3jLkOHVuWZ0B
 lpCwasbMVjKnPIoXIBx9c7PGC+3TdO6VQeirfCupj5Ch05R0jSeDQg1RoNvDQzGC7npcHKX3fBj
 ld+CVaot/WGAnhk1MdhSWoYWIleBw7RcHEpWQ5D4G+84ZTGw3N2pLfsDNMcIppM+5722/4JBoL0
 3dAaXCFNsvKymKDF4Ga6wul2WWEMKDZT+0m9SfTd/6YcM4houf/Phl1U6YA/G1WrZTkxxgtdvkH
 efGM/sB0xYSg9x0BIBcfQ9UXTldf5nif6/lFMv8BQj4PvvxxCphJ9xH9jO7u5fgAuGGRBG0AsMK
 CHigEYyZlNSLYsVIW19xq1OWVDl8dwywAq1Qp2p5l6QKzrmlWszvCWuoSBK4vzsefPGEjuqw5UC
 6ygENLDOQIWYMS2FnOO3vgX/MsoDXUYUd02k3qDX3mft40dmRIhMGlJLquLGOUKqOxMzV0GpoEk
 F+WZnn5uo9+VfnFM/Zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+fCEOgarhorc
 aaZalVNoCKZplYiTwHRyREWpM0YeeceSg166z0MkzmLaAa2GUNA8863Moxf6DBNnI0QqUCQLaai
 mN4AL/ZwM06WhAA2SiXoJGPC7La1Olk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
> Mode (FM) that can generate waveforms with more frequency points than
> the standard LPG PWM mode. The trade-off is that the duty cycle can
> only be fixed at 50%. Add the FM support and try to use it when the
> PWM channel is requested to set a duty cycle to exactly 50%.

Sashiko warns about issues that CONFIG_PWM_DEBUG may surface

Konrad
