Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583783;
	b=kRBuxfUnVdYpBz8NNAX73dR/RFJtA62kQyWiOXW+k7oW2oLV0FTv47oQYOhM2FAsD9Nz
	 XRvLtf8K39+wNRF2+AtT+yxZ08+eo3D05hoetLk4+4FR5d+Ns3yDlFDLO5JAQPYpANNjM
	 +AiRVRVd8uUEo6V9rF7aAu6Cto6S5mqeUapgZwiXbmZeTKbmipkdvtqGNWMyrlWfEM6ZT
	 ivD50uXtLk2BODfe6HhHp0pZka6EU3arzkqBUmNin+ovuPs4b5+oBqaEj69fRq+9bIPFY
	 HpgAoMjjENMiEM85c5Y5FvKuktzBj+ltynLIM9uBLIijgDyr8S7FAJau0Kfd9vmtOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MpwJtlkDCa3O1nvWRvDEQmUqUKJBMh5jtUzRm85Cx5M=;
	b=XYgo4WjZWwDnjAk+EM+8Jga0jJnhg8xqHfwSCl4/HLsn3pd9eP1KymWhCNgqvZufyknn
	 tPOw0FYKjpC+KgGlmTYYF+FrTsXT4u7asZCee66DELNew6b7ivrzc7sEMEaitEBZSgiAp
	 DnzJ2m/9h24vS9IsxeWfLfPB1Cavhi/KVI18Ko4ejKc/BO6To8gE4mttqaeiNUDFmoEKx
	 d6/9HvZ5JEbJQArJApuhY449jx1rL+wAhPpcxoQHNeO4UXxSdarJCcwDW4wGhW8SgpBDe
	 Goe2sAaiI7DGrM4/sl/zVXdTSCodmP25VGCrne/SRPdMAw2TcS608dg4C3eUmUkvZ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GkI+SGuA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=konq5EqB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C9F606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C9F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GkI+SGuA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=konq5EqB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDnx3126115
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:49:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=MpwJtlkDCa3O1nvWRvDEQmUq
	UKJBMh5jtUzRm85Cx5M=; b=GkI+SGuAlQazZK6QrWIp0Tpem8RQt6Gb1wu+EijG
	12zbqcBV2Mybd7hCuzZC94+ybS8pgPBHaykAmLVeX7CmjMJEilOa2gSXEiO6dlMj
	aVsF9p5WUZ5/AMUP9+jJIw6bsZsKnPTpIPMkT4huS+lIWjKCGzMVRamksbMEZozX
	Eq0etsOna1QHaV1EoQBcDhUo/ivVs18xWfpd5fy9MRcjE8n/Y9+9HG42NNWQ5/S+
	SH2Y/xMOr/ftI1URitshST6JVBl6KFTpm3cA6cBRPdIIMcyhj5NHdCzAeluqIbsS
	zSKQ8enBQ/lj7poNa+7WVT+FCdmZFquNccbJknySNO2xRg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8jgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:49:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so298890385a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583782; x=1798188582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MpwJtlkDCa3O1nvWRvDEQmUqUKJBMh5jtUzRm85Cx5M=;
        b=konq5EqBtGyWX+BEjV86f6IrX3puEhMqbVBjVxTOcYMuZtEGLPn6jtMvxtUP4K7Rhu
         g11D8SX7pR7b6LkUiO2S50m5P8q6ZXInT4buyHM8fLRVTLL8dqVU6mMZHRKby2Ap8QxR
         +q9jUiHtF9YdRg6lkedXruJ6SAnO9T6uCfJTS3wKgYZcYn6uhiue8K/JmWznjs6zIGNa
         ZrbCTqCaRSrvM0ZM/Ga9y5qNxk+o3kZQUJ/AUhSVpMcaDAqh95DBtqCJuw95OUgO9lXo
         55KmY377rnV/rXMYdbcE91c9hTPEitVUkK78vw1uzjrjAMH1oDZfT3ANIIU80XPrTtG5
         JSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583782; x=1798188582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpwJtlkDCa3O1nvWRvDEQmUqUKJBMh5jtUzRm85Cx5M=;
        b=AhV1DKsq0jYlfz04k2UGiNU/XC4pR/nHWwVbgBIaBCk28Qlz4owg1dl5xXF7/hv4Ji
         Q9Z94IuVj90mHxcD2FU8AsSjutxuVhcj7mBgz97gjJsxwCoZwwxnlcLBUEr7o4fb2RxX
         ZYfwTDycUrhlS/4STv38WSaln2IEy3iaxLilGYX72Pr3FDD4s7Ldot3HQ4rwjj4RUMTg
         uaJB6hJPfO1foNJslYS04bGg1D5eWd91qRSaaXDfbFyviOSHNENtU4vUZM1xca5SdvTa
         bFlL/wUNDeJSzShbsPQZGG7ZGGdQFAGRlfqqS1q7gH7V8zNn1qn222tJYKtD59M6lMrA
         4JHA==
X-Forwarded-Encrypted: i=1; AL+hErHKJEtD5X7she1pxz7nqcqlAqXSMcxuE+/H7DAeB8qfWu9Y1cMtQfBgA0uCdOpgvSdStwBi9jcddR7poIem@vger.kernel.org
X-Gm-Message-State: AB4q+uHi29Mj5yhogja3JDov3W5lyJ/n+VnKVurL4+g4fBbw2qFaSIph
	STH5qnxLU8cxKAqqs8l/pgA+3pbJKV3dn7IrFG0kH87oxBs1oMTfV75hZogXgnYHFOmd3JPeaEZ
	2jHhkNzyww6sCgm7zqyYNGe1csV6OEB2wegiPacu6aeRSvVNzO690D1YziGnk3t9BNNQBecH6DW
	cp
X-Gm-Gg: AZFdTZfWJDpiFCPn+Ce/hn/QVj+2s/XR3xLQXseM0Wn5W2DfQ+tNx9fdLRFfqFIZmpZ
	7gBTGKADaZrDsVQ3jeIK7qKxKDWSQLNBUy/gAhRAcKXiDywv/OhmfTLXTjQgHpyGimz+fLp6m9+
	/9Y5JBeHbS1hqFWwlNM4oROUPnWR2CI/LmBJ/bTjdjBLneBAXLHV+wUMnBywXyh/SfC6vNgGtVx
	LDQfY2ei3bQZGW4rWfVTuJ/iWA7R37KnVHc3F2fsYyvIe/LQH5Rtcq2iZ65OaanALKvurYZVfTD
	aw3cBk/NAdQ1rMH4anyUkE937rs57n5SxzB1/SWyaeq98/im/Kq5+hEtB9NJqzgwyNjhCH8Qkqn
	Eh8usLMrmKWL8sjFDbQVw9ognhJ+d6J0ZHuPvfnYSJ7GU7B1qZH1iJkJ66+/zbykqbN271AF9MA
	R4
X-Received: by 2002:a05:620a:28cb:b0:94c:9869:262e with SMTP id af79cd13be357-94f13e1bf45mr903328585a.79.1797583781375;
        Fri, 18 Dec 2026 00:49:41 -0800 (PST)
X-Received: by 2002:a05:620a:28cb:b0:94c:9869:262e with SMTP id af79cd13be357-94f13e1bf45mr903324485a.79.1797583780671;
        Fri, 18 Dec 2026 00:49:40 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225476155e9.9.2026.12.18.00.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:49:40 -0800 (PST)
Date: Fri, 18 Dec 2026 10:49:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sudeepgoud Patil <sudeep.patil@oss.qualcomm.com>,
        Sarannya S <sarannya.s@oss.qualcomm.com>,
        Pranav Mahesh Phansalkar <pranav.phansalkar@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smem: fix the check of the cached entries
Message-ID: <fxmlou3rsrzbflld5clpz5rxinr547ktp4inbex6w2knhpmwhc@yz5ukccsstos>
References: <20261218-qcom-smem-fix-v1-1-890715173529@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-qcom-smem-fix-v1-1-890715173529@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX5wB/fXBIt51T
 RHSmWTQF1ts/h25TLEPaxuYpH7+OVL+uqgBJIBcgGL1MPyIdOoh0tI6xm/MRGj7WWbPjJ2znuDR
 zijxS5qSuSnQ11XE5ZNJhmPQYEKHCmg/Fn/1fgPqY/mVrimzAgkljRBDrSRvXlTgFMwaDkHwPRu
 c+aGpuASSCQpZqn5AorRE0dqk64aldEqy++v5sy7+cRH20S0QbaQ32ceDmVttun37kKrx3Kqr43
 vKYIuJnvelOS/PfXUf8Fln0yUVQlMWH8ZoLbiFfYOrTMfOslqvJggrPm/8G5u1z3fueD0hsx+qU
 db40qKPwz9w//Ogwna7f5Z20HZlEvtsKOzL9n9R/HBUA5s9GvY9j5JAAayKaFTA7Vu+OGqC9/N/
 dkw7JI9mdMoz1sddRfYJABL0L0xcwqEWAH1HXdeRdkoRMKIt7WEW20tSLtEDuRX3cIdOsQBfn/R
 lAhQZsxBC7f79u3qRIQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f3a6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=9DS9xiJ2nzDxH8D87VIA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: z8Zq6vP5KoaD4ICBcPdBZ3Cq27VKtXkp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXwVO4lTB14ErF
 4ZQyqXJZHstOV/e7+AIDbsLrTiG482bkJF3UyPwvI1LURDfQW5zD9WFwXxPwb6QOVN3Y+HpahIo
 SyI3+W4wHe2CDsTl9BpsJ/1DQGF3WQk=
X-Proofpoint-GUID: z8Zq6vP5KoaD4ICBcPdBZ3Cq27VKtXkp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On 26-12-18 04:47:30, Dmitry Baryshkov wrote:
> On DB820c looking up an item that isn't in the cached list triggers a
> warning, and returns -EINVAL instead of -ENOENT:
> 
>   WARNING: drivers/soc/qcom/smem.c:710 at qcom_smem_get_private+0x1a8/0x238
>   Workqueue: events qcom_channel_scan_worker
>   Call trace:
>    qcom_smem_get_private+0x1a8/0x238 (P)
>    qcom_smem_get+0x2c/0x38
>    qcom_channel_scan_worker+0x80/0x2ec
> 
> The cached list grows down, and the header of each entry is behind its data.
> After the last entry the pointer is where the header of the next one would
> be, which is always below the end of the list.
> 
> Take the size of the header into account.
> 
> Fixes: eafcc97814ae ("soc: qcom: smem: validate private entry list walks")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/smem.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
> index 78b9d8b9229b..b63797188c07 100644
> --- a/drivers/soc/qcom/smem.c
> +++ b/drivers/soc/qcom/smem.c
> @@ -707,7 +707,9 @@ static void *qcom_smem_get_private(struct qcom_smem *smem,
>  		e = next_e;
>  	}
>  
> -	if (WARN_ON((void *)e < (void *)cached_end))
> +	/* The header of a cached entry is behind its data */
> +	if (WARN_ON((void *)e + ALIGN(sizeof(*e), part->cacheline) <
> +		    (void *)cached_end))

This is the third copy of ALIGN(sizeof(*e), cacheline) in this file.
Maybe it is worth a small helper for it.

Anyrway, LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
