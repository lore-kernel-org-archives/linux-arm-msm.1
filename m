Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848794;
	b=JvSCSAakCOx69PMVRDveLy7fQs9uEogfRNordEq/a5+u49f68S2gaSQRvfa+kY9u4MKs
	 A8V5LcXoorUCQVB4UCwSWlDPM9fFH4gLXt0jlXDiR/W0EXzMUGscgKzJVPiICfdTokWJQ
	 jzmJcmg1JnMZ7fDztxRnB4E5d7CyoFjRyw/bkLDWu7bdtqp53MeimwfwJhW1MvX8jwrIV
	 cE0odGRWOqSUSicrYVyS+5XWDf8JeyO+nA6LkRg0/xdCyUGFa0s33VlCb9K0m1W3h/1yx
	 dYFoeO6knwp2HO1fjryWIXMq/ndiF9P2A63Ml1IShmYLB4+0bVaxcr5oKzWIzhYHaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
	b=pj3v14nvrQsrFu9413m8K4zN0V5thGjHljf5qOL3XRCip1m3vJaxmwlRy2CoVxfffW5r
	 I1eyydV9tCHsvrSg5hSRRwKnn1kuCTr9BsLv7KP+BK5bYbWVQ9NZaxGxtum1iKJCZdIxA
	 m5FURSsDXdllPJTF5Xu2XmOabu4TJCgjPpnUZ9POCrp3S52Dz4U5imfbkiz2BTvr0WF2X
	 x/N2tLTFdWITvKpsAtlt/JF94gImjmEv5oQ5R9QrxDwnskrkfr3qg31EAymt98OjeFkLH
	 1VBI+h56jw72oM85q4RbIi2GExZ3VQRTkslrM94aEppfT0ddwxJQj1bsFKY8bwwQjhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/bEXSoA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C05E606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C05E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/bEXSoA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nfKo803937
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=; b=KGIO3bedx50d7QkW
	lOhct4MmET+yy0BxR9DFJ5vUG4a1LyjTMka48UxC56ddPOn+ktqXYYi7PvNZcvwl
	4o9uCQzuXU1pDDPb5vZ3ARnAQsYFbifgPTNLCbUOFgIFgQor4xnSkzrP4ccTSqLt
	5iuVjBNmCJKIuzMKmvFpfSaNbwPMEtlURiH6e3PhDYY+Yw1hSW8i1JodpsNmLIcN
	V5OFWfZRTkn18flBfjetBWUt6wFCmt77uslEEAG8kn0HNQ3RByeTmTS5U+WuIalT
	rjIHQv9nO4Mn6wTJznlCnhoebmWWrGltJ8qlVxBHWvxoWF0Kd175mu6Bzjzr21ec
	B55jKw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgsbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso102720285a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848792; x=1798453592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=A/bEXSoARk/hgyTGyGtSbaW6jjLqt8jHbUBcfK7VN5qP0osW5GUTqm/0J+HfBOHzkZ
         sC+068ut3aEBV6UwuojHjsUBFBrqklWE7eY/kSaerX0lnGO9CPaai1pwY9pU0W/HCiF8
         HWxb/LUiDx018urgPBtePSZqs/moGIhsyb06mrzhuJ60SF/Fh9QfuAbt6jtZY9dbcEq+
         ZW1IDMhLxXMVvBlevpvdwKn5tYtjKTbCpLTnFZFwyonHrHNHQHRUfvV29WM5Y6r58Dyv
         WIMNIAWwavOHKIn6NYJ35QRFeBQWntS3NzarYKb1oWXx9LXMihePeRTyLvU7VtBlUkdb
         jffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848792; x=1798453592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=C6ctTZSyaVU8tJEHK4hZQjyC8SD5vZ01VRuhvXJvfQIRnYSKsZ2H/k3PGw4dogwHM3
         IdNYuqKk4M17bu9rus59wjm+bKErPjlhdaA6Vu+3PXZLNQD/CTMJ6N31x9Wx0U+4nbcC
         x+uINd6iiegjSbI0DE3xgXLnB4WSSOkZ3obvRLJ9wCiMHuFo9JZ9iz6p9Bc9f96pvKto
         SsNcbWYPLlOB9dGib2QRB+2IScS97usedOhYfEiM3DQglu3ei2MGVY/eHArsNrBdI5Q5
         XAGz8gJJwdcnT7lpfFbdPt9dfRhVcJDvcH3wjQzSJG9VAvve58nEJQw0jhnjVocqQsOZ
         RCQA==
X-Gm-Message-State: AB4q+uHZAw/0iRoibkjCw0Ei7olcBc/dcDZh5sVVB8ZAe6LIgik+3pNt
	c3UDL2GQur4hdRW0ANp11KjslQvmCES64whMG6fMSh6IGW571Oo9YuYNh/hxiRn9F70cl7VFZwZ
	9ASlT0gfRZCLYHwLG6EdJblrydWIq6jikiiudpiCTmCW5n9n3O0td4VYgidLDv2tR0F7chlvcBN
	Oh
X-Gm-Gg: AZFdTZcLbUkxj3gphlAzg0JoobOvEVyU8tsjmWPPDMI0ik39ch8BVvz7NSP3IAz4IWa
	hJpSYx0lfN2B9ISbyY1jl1rIN5qhwcHnRSlURNqKr8bHVm3O61IjajnNMv4msIN9c+bdXq5uM8Y
	gBjGvC+eUghJ55bdX7gdwtc+EmB2Sbg7gyW21XDZCXQesT6XMXKisRb5qVBe9R9qZpJttAAiO37
	OyoBHcGjqcg81CHYQF3+B1Q3/PCmecHl7LbqgZQZ2Ffj1OVOyUJy6Ms4VkHKXoX1KiE6Lc5E/IT
	yCrOOfKYPAUyTf0T3SHky5KkTn5vbg1t7RMGEmMyQRR1vT0tvOVEcvWFX8z4o3AWuql9/vxCoI3
	Y1nuCHqIIgrYPUaVQPLL4O4k8Uoxca04/d7hD45rjv34U9K7teSqLRLKIN2nY30BbVuLQS86Drz
	d4YvRaYw==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6206171cf.5.1797848792229;
        Mon, 21 Dec 2026 02:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6205921cf.5.1797848791828;
        Mon, 21 Dec 2026 02:26:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:30 -0800 (PST)
Message-ID: <4fbdb567-d311-4518-9a3f-5190ef74b3a0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:27 +0100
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
Subject: Re: [PATCH v2 8/9] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX3pNFPUIz5BbF
 SLPYKqFb+QuV4LQBiS9e328PjsqFZjkLs1+m0rqene1xGlKUuqam+MYIYF35ftDtyY0JCxO4ENN
 IyTiNSb02AWFrQlWcAgpJorpmPLDg/O0FfcsP+G2yBBbwmwzgbcSNCZNgu6r5pscVaaQY62lzC3
 GpoKZs6hTUkUeMs0TkNKU2iPb6szQBRMiOR12xuk0aqVxme1ce1k6un0UXxQWjC0V5MmHLY6Fa4
 G+TSD1qRyEKYpwtRwJlrt0ZwLIIUHwtJESaa3y+Cx22HHINQMJQutA/PFYZB1b4+VhcyGuq+xL7
 7iB3FbPJLivsCUqL0NwocbpWLleryTCvnH6wiVQkmpmzjspp5lT21n3WlF0cTIxpkRYXy3Oiaxk
 L93Ri2uL90zJVjICYREnUSC7EctnyC5KcOf6bQbJHuf8gUO0JRQHs1SZpDwNWFPEtC32ZH7EDW0
 /VusZK5i+MJgIyqeLkQ==
X-Proofpoint-GUID: e0qM2bmqZRFYRfX2x0iu3K6IzmKMByrK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX57D3lErgXOva
 o7LdCHcwylNKFnWiocI4dR4sYQcAtUrAHLNgtaTBjae6g6gpbJ+KXgr4xbtpEAiBMl6ZefRrEbj
 mFjAVqwmhc23MP5A2vvKqAtDXMlUxPI=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28fed9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2ve781vBmJNEIDZuEWsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: e0qM2bmqZRFYRfX2x0iu3K6IzmKMByrK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
