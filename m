Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320703;
	b=yYoMiZEsmmS6631qkWRMhWZm3d/K2/vBOfj55eqo26dAwyqxjB4Fmnh+tQfGgepVae7S
	 S9I8XGCOOzOYy8e0N+5es00gQ43OZAILQC3ty3bMmeHFlJ5BlrtIhdVEmmF47exgiWdRa
	 dkCkd6mywqcJcIfcvMYXHOSv2rNrsCpSvQeCMzEoQhz4uBXB6sDK9CFtSZPNbqa9DYSab
	 MSSs3NzJOeWXYc9Z+n+WG4NQb/Bp6zjM+8OwHnW8mI9rQpXaA1kqybvncH+U0lQIuvLSf
	 ddklr5fngcjJVN1yxAVwIdc4hL2+RglNaOmnmycv/G/u9hjhTEv7xTDN1XQfDm7pxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
	b=cODVfBd3gj5b3Wo2VVzd1OpjicvDl0qY1MAqJln1ufIJ6dbi67PqVmO+HkjBOs7lE/50
	 Vj7iEP7H0FzSOf/EqmoUsAz2oie8eVHMho7MtoBgxlC+AWofkUyiufS/6Mb30QvmW8hfX
	 qZZK36vAXMcYNPtpeR/1iit08FkicIZOcvrnVraQxmfGw2n7fRXfmKBmzg6uTo+t02qa5
	 7yg9e3TWuEJUaKlYa7C59TC0Q4bFg/loyT+6IQIoddfu+QzFCCI+TJ0aSdIt5IGq1mA/L
	 CD0h7OXYz6nipbpDS+o8rMip7uudujuaeFM9rNiFXzqiSJA6yX0epwS5+PX8WxfQpaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L9l/DpWz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B07A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B07A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9l/DpWz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GMWQ2932572
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=; b=RwJYlqfChyd7Kymv
	U0508z5itxV4fsvuHELuDgLNHGZ3HTaR2YJ1I2LzTuwqxU49/vikAcC0Dzc2yM94
	VUJiVMeeU5Aj5w3QTRokRJwGLAFZBieUmcPk/PaGrJsdbdu7+oeTiZkY1P4pKugI
	nbTj/v4RCkLKNoYR7MsTu7P+ys8D6Lf+xGAczOKsxctzSH6jdNgttc6fidadqF01
	lq/DUwMkviuvBThE1exP6cJu6NvmpgmCG+N2IvhkdnR0SL0WYDofF9yBnVBKkh1t
	Vzr5SqQw2OPzCxMb14mQziPpg7HcsEgkY8bQUEN0/RXYkfugn8uQX5kn0LnNAGY/
	K/wUVg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50vyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so382887b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320701; x=1797925501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=L9l/DpWzMFz2S4OkJJRf8OfMabGBfabtmEiwfgJ1Ce7yWf0VHxrf32o46HDTFvE9hD
         Ng6hsjom8xahAtOnLproThLivTAhTvwTvBDM9ffL4Es+kl2W7CDufwY+WHt2h1H6A/lL
         jOYSFZhLHcdytXZHG1bI54bEDtbNTCvIK0WnQMbRy4VKVkK4KF8QHy5p2MCCR0rdDvhV
         94QWt0zvEwHA2Xbu2Iooxpq4OhZVnGSFA5UOw3CaNX9hoCmLkmIhh5MfsKobAEm7RB/d
         QCiKkrgB18WjDMmXhJCOzar2NGiOzSGLWjMMr3ribq0oEf2WKjshmUg6VHA36+03vcdm
         9xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320701; x=1797925501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=Cg1gksMvilvzeQmG101hYG3YzrBIltpsH6VgGJjBq26zwsFQyY02p1IMpv2fo/7nN4
         PDZIouwJhc2iOhzvqsazmxp9HGS0Jnk//wbO5y5IqhSmoiyl+SZ49xCph/1W/A1QMlAl
         9p+lg2mloibMAbYzbfHJ7wEPMFXxAIdX0bc3i/rHbRHYYo/z3dZwjS94xFHswYVhaRRR
         Edmr8h0LHLXw1CRLPyqUxdjqbrmQtNzBaR9eQrvxLq+54HTH1THp4Bv0RITR8MaYMBjD
         CQP2Pe8ytIF7ZKkdDeu8GSaqymcPHiZhJrO1Wt/ipbtyfBRuvb6GVPBza1lkEKGklCXK
         7iMw==
X-Forwarded-Encrypted: i=1; AL+hErF402xcMJ20N1o9eCHDWFmsgECGNWL9fKxxMVXNdIhA45PDSD3WXDS8NOeSU/N1RsWQnTD3ai6yWDAabBrA@vger.kernel.org
X-Gm-Message-State: AB4q+uG4B3JRfcRTIY4hfmLpofd0H8gM9W96Df6Low8kwmgzHQJSUEJh
	+PV+W3E1/H/l12n5QO5VL34WvsosNY6EqvJaFMk59zNZg77ToBMUo8Rx1mHhtqmRQ/jV3lzYn3c
	q9m/DZmoWN6rkjmXqQMMTVIqB7OECtwvVp1p1nxFDv5EcLFXH6TdWKDAnGyg/M1wXrmHO
X-Gm-Gg: AZFdTZfxHlO5o9uYHdDPURKVrrkFR51Rrr0nJ0sBK7D8r8xKutrBIMQ8bHPFeQuLWRq
	fuACpcaoLop5mOuAvw/QfgcINcntVdlz/Tiz7UmbyKAmGWY5rUOzXbs1Q43GJiVbzncuUGMrxyW
	JjXEbgPLm4594IT/nCXUl039DDfPvhsE0HpS78WhOwUjR4HXHwSM4ZY01AtLP9mYTCJd9S9F5Rp
	wT2B0ILzxSIDU5P4tRHbfKqy0vE6wSdLeQ/PpjdI02rEIRgsman53I0EPjavdEG/9aBInVdVpSC
	bd+rA4ZA80aAk+k5JqJsIMJOyM1Ju3RKJo+SPPdBWwEeBTj7gxWbcU5TDJb/TB6qegME8lUvzsh
	lCMjp5xzA3DU83hAffefJ0841kzTkXvX7vDU7BiDDqcnEeLms7IB9ghmqL6mtmeMyzuHvL/uHPk
	Hm2E918eOo7++3
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899157b3a.30.1797320700880;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899143b3a.30.1797320700335;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm1084688b3a.50.2026.12.14.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Message-ID: <8c08a23a-1d59-41b4-8551-f2363ec3eb36@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:55 +0530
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
Subject: Re: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20effd cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXxyq67Vx1aHXg
 8ON5uErYnGVmrAyezWJ3dfQisT78tEGSdjhpI4nQSoAMtXbCRlrJxZBSkdYAGVX5Xo3V/fGiK3V
 HC+SswESL+ALvHw6iSOZH1O0Yfzg3vKs/n7rUX6qXMlZ9Hy7iMYwJ5aZDlFdI4CgbEeHUEgCT9V
 9piVRvA00nqPI+MbgaEi9iNKOumJKjt17Mk3RsjvfY5KBdRWMdEXmg5i7Jgp1qTZWev7HRuRBfx
 GycRPyzKxI0NUvy4Zuc45yAcXaE8hUJfaWiPoKk7Acv0oPadZDSK+0qotqGHSnZvSPRL1fyFqxb
 OZbUUCFkXeB+KiK5AR/itahPmLOPZXDCzpWmZXqhNSZmI4TBe5PDhlhJ0PyvN60TGf2dX92d5j1
 ekyaD2t1lp5dN7EXmMRDL+VjFJyDY4Jnn+VuesoFLQ/iI61BXFFztVgZEo9Bbt7Y4uS6+T/vDOd
 O7MnRXtNe/EKks1l08g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+JE1ILT4GjFz
 UOTcqTjfiFOFxYhurU+EzKvBVJee8BQbKCIQMC4yv67OiYDKjYeORR+S8j4QuGGBJ3pgWdUJhld
 iggCAEZjRAYqPLRX6jm3uzsc7whzgW8=
X-Proofpoint-ORIG-GUID: OI851PGlS9TR9R4WgP7VgI-rvmkihRSZ
X-Proofpoint-GUID: OI851PGlS9TR9R4WgP7VgI-rvmkihRSZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
