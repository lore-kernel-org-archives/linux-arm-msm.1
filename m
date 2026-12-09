Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793266;
	b=1m7YVOfKagBfS/Gt4BYZMe4pOoOj65qzij85cHgClRTFVCrH5jQ4ExEX3m3qFeD9Ny+v
	 ryP+AEIPnSPKuh2Hdgb9hzs47nz9IvXlV0OgmzvEfwyj2/fmJiImV+8flKwL4KUPF1zoq
	 3qlse3++/yORk0BYzUMqW4rxq0hb5dNFV1r5ukQuShvbMRKFtricZfdz9zCHO1OJP4FcA
	 EVnz4EzxV6rxHLvDqrK8tgt0QoeNECGQNZFzppyvsz65sDmV/qq7aEyqyZpVNugcGK7oU
	 5YA8s40Ls5GWk1gL50e/if01ZIkcUzzqQVpBl72LE19DzZ6BPZIPoL+d3SIJGLiNWKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
	b=t26efTRJsJHLJDcrF8SWeD/NkI8oToiUhJa/xYCKV/LGMtSzTDNWUt2Jpr50alrLpcLM
	 F9zlUcIgHffA3WeLrbqe3WGjBS1bJk1+f/8JEKFIVGOtp2rh8YAbh4TmchiTMrEcrhKFL
	 Jf4a82KBYYwCVgfjhVmOcQ2itJK2wpZYYR5urRUn1lKY812txZvLZboRVNdlhWq/lo4Bf
	 jYaeaGjAlsmgEXEq3zvEQ4GWEH+EXTzQmG2L4SWFUNmVWC5bB27Ns0/qU82l3OBuFp8Ju
	 pJs+iKJTNnNFZ9ODy0A/sj67SUv0GL0McvnbnU6ShS/7tIHjp5g6/voi0Dbc85d5idw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SjfR+EKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqTaXhk7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23237606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23237606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SjfR+EKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqTaXhk7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94WHrB3869587
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 05:14:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=; b=SjfR+EKR2y/hgCsh
	rARa/rlpBxDJjW1AGe0lcKmLJ4JoXsRcVarS/1xmiCPqKk9cWG6sibYssDEylO/U
	MPgW8bWQSFtfWYu6pJWh8LJDmeSJ+IFihAAJmg/Rfa6RDmyY1h9//H0P0N3qlV1A
	7Nb/xvAR7LhuM8ZBcqq/hDENJF94sOyXWUmVqZBFGz1ft+H6wi4rbXbRTl/bJdOf
	p89rfDSq37IP9FMYsnGOK5O6UbKOG6WDUKLW5cRMsOjv23NwiuGw3UIxxEVumU3U
	daq5EWe8v8Fak2TtULHpg12A6Z9WfbZv7GXL9Q5sRh9GkTV22PdwZlz5+xGATmmH
	ZqieGw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19y8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:14:24 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso2130326eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796793264; x=1797398064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
        b=XqTaXhk7ASyc90+6EPRdSFsCZ6TbsnLA6NSODbJK/nx6FGcKR0Sr6LBePxqU7q9r39
         B/NAXx90MsfkymZOSQ+xLRvjDzskE7xVB2/Dp8xpU11RYzuSZs5WMlkOqU3RkZ9ZzcuV
         4rfkgIbIvYfbvYumocuJ36yJ46Us3c3g76gEXvghyyRX0B+R0C8mQU0jHofgepqLbWLM
         FIxvivYdB07IdX+UWPMl019Q7NVIPBVTVCDlhEamG/aXAnKQtXlr6qiauDMN9+48N9sg
         sZBxqVY1dYKGKbVOyma1dG88sQkCaPoEHNX2Ub7OvRaoqM4sG1OrZqAFgbeqsgJo5lOY
         H61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793264; x=1797398064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
        b=1QekmUKbKlxjN5xjpSFVOdfaow9lzCP2mNgux7/Xwfhs3CKFChm4y7uHgi51nWG+gX
         jiugBCYaiWtH8TECng3OUugw+VZfOdwSnji3W4flPFKY8/CqEk/GvFsx/aMqsJRM6EwT
         WZ1VwIFxC/e9Ak1NnGyfZn1CB496hJgiaoWWey8iJ8WiFHCiAKvRgSjwcuVUhc/PAFoI
         tnAki1zfwIz90LwrPcgeDbHNK5hHw9zFAg3eRN/JbSHhDKl6YlmY06Qw+gk3AbHawc5S
         kKYTPL8cPqHZisHFv2s7DCGjSnI4yuwi01qIXp2gOQE2StlcL/iEC/fZnD3m3g2Fj4zW
         1OUQ==
X-Gm-Message-State: APuU4Z+orLU2IG++Th8O22MofkmldTL5wLPTe1Hx7MWZd9/TpgsupPdL
	hv7vVnfWAN8pow9g9rRfyYzKkVL+WjwYm3zHez1pWBG8Yx8jOF7Pmw335Hv/iUCmVJy+zwcOKkE
	mFkImZvkmfyPsmA9kT1BElamhj5BtAPptEWruQqnNIKJoPXZ28Ij6zQ2Ecah8g0hPkHWw
X-Gm-Gg: AZFdTZfHBP2L0jqwAOOt3D3PbSlWr3u/HFtGcl/XuThYJ3C6K7ZvHLHtbbMoWheYswH
	2fq7uPHXrpKtAjegp1dGA53gH0L3/406NwRUB9lBXB0V9cX3XUEA/9sRKyflM3idqerqsvHuvCK
	C8J+nd/Gq0o2fw8CGlgWnNY3l65JgVwPq89VBLtF3h26xVticHy4QswqATPXLRi4V80+v2QMmPK
	EUqOqgu5PRw8vHH3v+VuuEJ9FQeyBXKSieCYndvwbxE09tcMfTEWHbGlkmYvCbNYlGFIb+3bZR+
	fNYC1t5fgjDV3YEcQyh5/ABzMyIoq4dPkOzbngZn5DtIOpW3cKJeO4nKC6M4x+LkROzMHAkClcN
	6NjGuFeoLCbEuRxF/27ldg+jIPIkonpJo0Ep0AWS4w2L+x7IBz4k3UQkhq0o4MQY7JjjSIVVDjX
	M2Bg==
X-Received: by 2002:a05:7300:8249:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-389bc393359mr1860646eec.33.1796793263941;
        Tue, 08 Dec 2026 21:14:23 -0800 (PST)
X-Received: by 2002:a05:7300:8249:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-389bc393359mr1860608eec.33.1796793263261;
        Tue, 08 Dec 2026 21:14:23 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm3620246eec.4.2026.12.08.21.14.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:14:22 -0800 (PST)
Message-ID: <b748d9cc-1f5b-44e6-9653-40e9a9796469@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:44:19 +0530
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
Subject: Re: [PATCH v2] soc: qcom: rpmh-rsc: Write the sleep and wake sets
 again after hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-soc-qcom-rpmh-rsc-restore-hibernation-v2-1-c615ddde94c2@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261208-soc-qcom-rpmh-rsc-restore-hibernation-v2-1-c615ddde94c2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 3u9nKqZA4Mhs7IGHMB8jGI767_V5wggc
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18e3b0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=9W20NOGtvPnDf_pXYe8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNyBTYWx0ZWRfX2X9KBZYOkwFF
 4yADWZY7ruEUqWll+JUrio1TgWFi1Tw3hKRyLk1P81vClMVQZg/IdXySFzOhEEcoffBgQXRXvKx
 P+q1PEiW1lmCFvYJwDeJ3u8LpyWNB9aUACC37WcJqv+EHdhWwU0ydj7sqOmKaM+UkZO4Z4YnDp3
 DJfmXzgSTNVKAnIrC3hH5p+dn5wCIvNPGe8tc0wTaxdewBvhXKMDyR/8Ig0+zJ1nKPqc0/wLv6O
 jIQeuY3df2VajavGJ/39WYIZyols1nkUakhLLBpb7V+3H5kWBcL3cgdLNwxLli/RzQZpVqm7rRe
 rfcYB4Di+PiEamLn94aYrqtWsqqevBkmQDxhgb2RMo0JfsH192vY3omx/5ax5nRjdwVNRNjJc+r
 EgigDPAHdUYMBECERabPfiA/yuJAYpKxqpCokNH86EO7rCnXwFEtai8+XKkF6y3VuAO2J3zvq2F
 gpUbE45UMQQAoSAk4CA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNyBTYWx0ZWRfX0/793s+GEBZd
 Cg2RdSfYWfvi17Kt3NJy3P/6j0s6G0zneQyF++DBtOLSBLPfw3MTBPFPI8M2y1z3zWeYoJGHLn6
 gNIoTg76TXTTJMCTgINOdenTfreh4Lk=
X-Proofpoint-GUID: 3u9nKqZA4Mhs7IGHMB8jGI767_V5wggc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090017



On 08-12-2026 15:33, Abel Vesa wrote:
> The sleep and wake TCSes are written by rpmh_flush() right before the
> last CPU of the RSC power domain goes down, but only when the cached
> votes changed since the last flush. A hibernation image is restored by
> another kernel, which used the TCSes for its own votes. The cache of the
> restored kernel still says the TCSes hold its votes, so it never writes
> them again and every power collapse after the restore applies the sleep
> and wake votes of the kernel that loaded the image, until one of the
> cached votes happens to change.
>
> Mark the cache dirty from a syscore resume callback, so that the next
> power collapse writes the sleep and wake sets of the restored kernel.
> Syscore resume runs before the secondary CPUs and cpuidle are brought
> back up, so no power collapse can happen in between. A device PM
> callback would be too late, as cpuidle is already running by the time
> dpm_resume_start() is called. The callback also runs when resuming from
> suspend or thawing after the image was taken, where it only costs an
> extra flush.
>
> Active votes cast by the loader kernel for resources the restored
> kernel never votes on stay in place, as the restored kernel does not
> know about them. This only fixes the sleep and wake sets.
>
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

Minor: all changes could have been kept under  #ifdef CONFIG_HIBERNATION,
otherwise its few more instructions to execute when hibernation is disabled
but syscore still ends up registering / executing for deep suspend/resume.

Looks good to me.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik
