Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334292;
	b=r6dIPe3r25EKWQJ9Zw+S+mbnDfMY8mvDjUT/UIh/OS9KR19WH6GzR3EUyLVN4CvDQRAg
	 aFGHWkw2H7s4InfRDWcVwWsMcByujS/vxevFK/P5dA2vjF0bxEZPL5uDKCqtdZlMk9QvG
	 sW5z9xbEn1zhSKFtK5HbNO570YB999eyMOK/5h0nXKkDSK/UNTfscwCHVGuOs4UOLNaBy
	 y+e4LszdqU+Q+TMtZoGWkkOMgxm/bHJPZ3W/4mCKEOQUTaCDiMvO5IvT+MFlvyfJaExIM
	 Tvcrs0Ye+YEHNuAxJZWjhdKQ69y2+s8pj+TLpLnjl9OOTuE4J+QPF+1JqKdEmnO4aiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
	b=xOdyjVssVdJQPKYHfsYqriqQVSXORFea2QHGzSRMpPZ1psMitdfmLrrG1OgzHUWINUia
	 uCTWbjFfHTP0cVQQcZK46+dhfE44uRqdI1zygkCOHh7KbCkl/YRPlZVcvvXG13bCFsmQW
	 t1n2JY9dioSZsyWXqXci99qKxe+4DmZjDH2xyaCY15pFPAhIpjeNbFHTeHqOsJjxAlnCX
	 /EenQ+5XhQ59xxnFJ+cmO+fqeetudhziPHgX+HToe3Xxmceaon5QqpvoznwEbUQnDiLro
	 UvuovdhQelVT4cbG8oCNuKOWfze+HXw1DCLlJBWwevcAQuetceCnxp5QsFaYBDLCvnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FDA606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FDA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAKol51465320
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=; b=HKeYzAfQ0mlyncRu
	oBhxsW98ZW0KQ43HlrPLhff2Ctm3M4souOrBg0zFjv3YT8BZPKgUMAcPCil/4X1B
	MgaKJVabY90lQZ7N8h9mV6A6MWCeVKdsKFuOAf21ZHttG4V9TViSmBvejba6q9+3
	l3Vwa52+rMs+axLpxWXHgzjEkMNMRmcvCPoT4SU9BVNBAr1om2d1hW04woew7vIy
	+ojxbDbWLe1DXgpaVhmkDl96erNledNe//39Mtwh+NL7NZKeEsSoRLKENAjDlcdY
	1i/+rtQgSrY7VjaXYND/bJFHHDFAYdkWzSHKMLBNQioj7eSegSm4DQqd5NeDyOfg
	v9+GfA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41n08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d659d9d106so10147137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334289; x=1797939089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=IlnrLQtpRLXfMQMpAah9z75aej/SMTEmLgTwGkYs4RDkYqZN6aQapZbiihbR52JUSm
         2ltCzVIvOGkG9xJQ5M9DbpVGtAuV7qvgMwMnYlmgZU6EZt9RJqlbojQFAWtl1xITeXho
         06mzQC3/qqVqg1Pd16OhdQs3rVBw6gLjILUWgfgKC78G3EcS3X1ojIKDTX9+EbFYIwzO
         DvafWfley5aob7BDIhH2jc/mwqeiOA8w3DV+4NS/BgRKMG8BL/IF9FhnkA6BNKHINVsN
         DK0Og+7AoFOkGnYgz0zU/5oCaVpi6J83/ttbUJA5M8UsoahsQ1ArAtzxgG8weRFo2kq8
         fZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334289; x=1797939089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=B4sAOcNlg86ZwmrXInu7PNsSAdjR5q5VFqQOlrrUZoBNhGRZj4iCOyQ3Ep1fK1pLek
         wAS+HTQ68WLPkfa7hwYWOWusothL1r4T1gts9wSDDLh3vAU7DrBKHSkvl7emPc1DcGQ3
         Uqok+xjqHQVG9MDd1buL7idAv+G2cLp7BPbqtzu4lUHuSG9NRAFA/08uoSIiO1IOSoZH
         7FU4u7cKxkWUrmfPcclYIOfLTsh9MHEI74lIC4sduL6AWKAMllaI1brDkpVhy7oIVGGe
         X/p0TIZEILMEGke1JgVEAJdthwUoKb4uvsFxqpAW+olmobDQ3/F+12s9lYbgJZGrt9o6
         CKHA==
X-Forwarded-Encrypted: i=1; AL+hErF68/QdYMh8UX4dX0UOfXVM5NM8MVwv7uvglOSavCwmqCUvgYTyEU2aFWWd00pYT6OZFnnt5QeJm9HTJKTF@vger.kernel.org
X-Gm-Message-State: AB4q+uEYCbtDCA6mM/0Gwm0rwo4hRcc4h9Pd+PSP2eSOgm74r5m2IUug
	UcBvruhWxbPhPshvMpWI6rQfPCgKcXtlcwniPTIPOFciNTME3ZRlFsMGEenT+hYPX59sFFeKW53
	hAkBSOfNLk8g/1R2O3tV43Bs39WMkpS3BnIXNRpagoOkIlUhtSRYowvLhp2r/ZzS79laY
X-Gm-Gg: AZFdTZc+Pt4u+1pJYxkJAl+LOW4CgakB8tig22oNEV6FsOXrRu4c5ss3o3PhVdK1NhS
	REH/rOSLhUQaTgMrOd+sCptgms6/1qAqPgW5Xl5BWekpdTYjEEJA0DEF2seXn0PpdExuefOrtaK
	X7vsSu3CxmFvBt2SVgNDdVl8V1X6ZCttC5x0fBTLAS7HAQsmeIlNIE6xtvBJ9WbDJSvXgBM/y67
	L3SDi5cy2f0bIVFCMQfUNEfHeHlt+DzAtIDihbNtdqXKCyjOXa6AjzwXOhQmhkaaIyr1M8/ULOr
	2pk0ylob83CmpyUnQfZwxge/CcUZJpcLTRdLJ2nu7UFamXuxpvbvW3VRlOBXLA4iIH3i/OCdHyR
	HVY8IrZ+HtndRNPOWeHHP+HBW5X0WUZ/cHGNHT2TnMBls9u9WT+XiirWPradjBXv/wCFR9tM=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410392137.2.1797334289057;
        Tue, 15 Dec 2026 03:31:29 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410358137.2.1797334288593;
        Tue, 15 Dec 2026 03:31:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm562220a12.17.2026.12.15.03.31.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:31:27 -0800 (PST)
Message-ID: <47347d5a-4b91-4f4f-a0cf-3563c4326a05@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:31:24 +0100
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
Subject: Re: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org
References: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b212512 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=03F27Ke5zbcmhi08f5gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: tl8MWc2uISO6txcJsDP8KNtfBm_0aiGV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX/vekhCgrnrRf
 RtA+ZUs24+tjAPkmeUfbvY8n7NeDr4tgCliN/OoIAoiKXt3EMi38sEeCDHSits/8wIEY9TvYoXK
 C9tPdnQutwMnEVKpG2odPhINeCvU9IvoxDVejlEM5aJzVuotXfg1rPg/3jnQ7o5xvhWlH3faXUN
 jCUP7EEs71bkqjE++i6OuCgIKsARIaB1stK6T6ISescA7RGBH4bp3dIbAN82hH3Q9lNWWPAfOdw
 FTj+gY109sZY7A6BDnkKQtqvBntRNB56cGfgxNCP5rrshTerp8KTyr+EqbpLT78KooDofXGMEQ/
 kTuD81SxQFGse2GqQ52Opn2WIF2DAWSWYt+nevQVvxe5gfq06inN/RaCx29kuEsWM10qyuUiZKO
 szY4WV4SFPEcOe5bp7u0ZHHviIYIcx1StEnLaxkRr+xP0fdzLFbY1cpp4qx7s+uUh/pW1mLUxsl
 BVVXhJcA1Wx2ISltbLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX5E7/BBZ6d2BC
 9pbcYS210Mqpbz2xUu8YVMjdP1MH5KgKM/mZDepNEMPelKBd8Y4urwqLuZgtEoroIz4F6aZ4Z/5
 /atCYC1NQJkXmzaguHrDyS+aC6i1i7s=
X-Proofpoint-GUID: tl8MWc2uISO6txcJsDP8KNtfBm_0aiGV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150045

On 12/15/26 12:20 PM, Praveen Talari wrote:
> The GENI serial driver reports various transfer failures such as M_CMD
> abort/cancel timeouts, DMA TX/RX FSM reset timeouts, RX FIFO write
> errors, illegal command interrupts, and DMA parity errors. However,
> diagnosing the root cause of these failures is difficult as the hardware
> state is not captured when the error occurs.
> 
> Add trace_geni_se_regs() calls at critical serial error handling paths to
> automatically capture GENI serial engine debug registers when failures
> are detected. This includes M_CMD abort/cancel timeouts, DMA TX/RX FSM
> reset timeouts, unexpected zero-byte RX DMA completions, RX FIFO write
> errors, illegal command interrupt status, and RX DMA parity errors.
> 
> Also improve error logging by reporting failures when M_CMD abort and
> DMA FSM reset polling times out.
> 
> Dumping the SE debug registers at the time of failure provides additional
> hardware context and significantly improves post-mortem analysis of
> serial transfer issues without affecting normal operation.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
