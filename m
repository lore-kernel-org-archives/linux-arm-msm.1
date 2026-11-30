Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025654;
	b=DXly2DU8A9FXz+c2s/6gqknHnHouhe43nxhKpi7DQqHz6y9jotEXsYwecCFoe9gITOi8
	 IEklcmGn+gV5bRLNsfS2dyai6ocBhTc/wFRQuU2d9EsBaYQfaXvyPPH/Hn7cXRYP7tvXW
	 ckFa6KKfL597WYJ0gm24CJT63ADut+0iKc3/zJmfKdysFwskh1PkYbEqrkPUW2eIb7CXJ
	 Az0NK2Zm/aZTQx6HUcWCgsMEqZXk7DizUOfFgLLR6O/uJnP7azUpbyETvV2LLH1BiwkUu
	 sd/4Sv1rNXEMJtM6VF/vKRGYEnbSpJmd/6sP3JkQMrn6teiRWqmaAjoKrmqQISuHWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
	b=Od768USOK5aA8SW6/tBBhdc0ZQ27FVs0kVK8UswSyhg/sz/hUUKID8Tai+5M5z8/gj96
	 vwZcc4qN8JKfwalVKTX0bnBGuH4gmoBGyrCMuOBCgLhV4XkqL+DgnH8ZDNUn6fjE7Zm1h
	 JxW3z5WqA1pD3bWv31MSKbCUq2I7I9P2V+xMUmJMZUuaOiDOId5ud2rtG4y8pkIeu4Aee
	 VNJTAVcPRYhCYQqsXzbOMMUMFepR55lht5invYtWnO/l9jvfccjgkfm5SU6FmGvQ7ViEc
	 vJynqHTeptGjG/8q9G6HxDwPN2k/fu5Sb2/Xrw0NkiglOU5vlGvNhXusxz5mYxLsCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzLEPpF1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXLGECtn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A815B606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A815B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzLEPpF1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXLGECtn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GU9M1298876
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=; b=IzLEPpF13qSfmA3E
	71rAmWRib7NESBLmBSFW22nnpLULGnJ6wqYI5/VC7vzo6lx3A8CGWsBW47jpGl2g
	T39ubepjvVbD3UhDpEHuPSgAY1xGvoP6IZJ/QU1/6M6uMKycUA3UVtqk9jm6uqPp
	4W7ZSHnPYulnz/m08OXSzzSizguwUI59hMlky9nMlg13ZST1uLjHkSmAOvXaZVpp
	OExKTdCyzgxCvKlYCtARlzD9lh/KotgJri+ZLR7WXjz3fmA+Ez8sg2eVvmJMQPIT
	scjacjm6HL7D40nFYxlqM7qxW3XDKdy83RIW9wOPydsMG1KKeccyctrDvg5aJfts
	XtzjlA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d84w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:00:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so47545185a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025651; x=1796630451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
        b=XXLGECtnnweFeDYVavQ42oLp7ZaUKoSerMSz/XJVMUCmSMic2KB40PrsYwGWa6n0Ry
         +8v1qsjhDszGoF6ABfnnaGsiwAVfhSFDHpNd9Hb2o/X+owFTw+muzkofoBL13D9NlbBA
         6wWdKmoultOP1QbNKF2DZ07IRVyCl0dx1uKYUmDSycil7Adq3FenS6KmYpBqWqBncJZo
         hC+OHUe0WFUDXR7KgTZBXObWXryq+igueYaCDhOjSpBq+/qiPP99cjYACKOWnVjkkljG
         FWvJLcpq5X1f+bSsysarIZTSBPqtQ8JwZQHciHaNfreGyvsID7BSxnAmtAW2BlM+b4hi
         COIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025651; x=1796630451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
        b=avJmS4QfR5RVUrehQbpm0xWBz3ufwlUnZfL8y474+BNDmJ6O4BGIT89msIs7rBR8nf
         5cuKem0VhYAcWr0jN1sVzG/wAKVmW3ReY2DbLYvm213Yzk+FOCll0Nj7y9SEtIX1dSbn
         QmgisdKGcb9MOz38Q86GUMAKxnvsktf7fKe7MztzT0B2IuL+r36sk+VkEJPKH8n6iCQM
         gl4UTaBbj1twJtLpGEybd0w2tIfJuZQiO8GHHaY71oNUSzdbzZ8T+/an9VlUxb7T9LLR
         j9NMqfkJEN/P3G9ih6Ow28RYnufB9GvmEt/3ttHz74OZSXVW9uoKRlzXFckm2aYcAX9U
         Pv5A==
X-Gm-Message-State: APuU4Z88hdaMENs06MrRGPhh6I92tZCyAnj6pklFTOgPtFtJ5j80NnO0
	xp1I/IfdSffMJRaiN6Cau8/wKpTBzJ7hAvjxp94t9G07jz0xyZfc3vq8PhNKtS5xVTCoguDlqAu
	k3O56mpoR0p7bPh5p5dNd37D0Fn8oOOmZk3nRVpMSVecWdTyk6oltL4cc7StKtOyeyckD
X-Gm-Gg: AZFdTZd2Y1kIdMTDuoaW/8IBJsLO23Xh8Dmo8PKR8LGroQVA+h/TZcw6HfP4aGubrcT
	Xxdw6mgPklJzCcQUIuQ2ZcvNNRYG3nmA8NqKSUVBQtF+E8vDiBJpCDfYJfzvA+2oPzeCriTJUrY
	DUQ5HqrpXuOrx0Ws5Xcz+zJiGlS9fpAtyKHOrcgNUdzpzVwkU+3OAQD5sda7XLpC4Dx7XQe4dj1
	ntUUiZ06gzypRyr4clwvxph01mn8GZIJjgt1kwyRwIh96YjQNYgeZUsrh65QxFF4t+qXLynZSld
	z4lZIsBN5p1eRUY7kRw5UIeRu8THf9YJ/uqGp59uDU6UOwOAmxopMSESWsC+kxy985IDw7ZfF5X
	kXXC+Epss7y0nFA6wqrWZv+hWbSQjIDBa1LMk/O0Pwpd9HR0NFdeS3vCkrZNVF3BxZb2qaYM=
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id af79cd13be357-949ba82824dmr5432545885a.1.1796025650719;
        Mon, 30 Nov 2026 00:00:50 -0800 (PST)
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id af79cd13be357-949ba82824dmr5432537785a.1.1796025650230;
        Mon, 30 Nov 2026 00:00:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afca58asm1100500166b.65.2026.11.30.00.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:00:49 -0800 (PST)
Message-ID: <fb9072e2-f82b-4c7c-be45-726454f4e858@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:00:46 +0100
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
Subject: Re: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
        quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aUQfnsL6TxXljmWoP2qM-BTbPq-3cyDn
X-Proofpoint-GUID: aUQfnsL6TxXljmWoP2qM-BTbPq-3cyDn
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d2d33 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bKV3sHEed1lmoEAmaOwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXxUWyhdE7goAz
 uF8JLxxV/s7Q3813yYO2XMYOVStns94cxsz+sixmsHG7EyF5hinlp/B6M+GlN3A/6wWbq2R0dBr
 MpFmeqOoD0CnjeHg/se1bjaSNlO0rTU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX+7s1+LBenIC9
 s8huahfj1prUU1Coi+dTgZ5nQd0QAEtXS8A26wYMv/HRAmO8Dqgo+n/iI3j9O3BI+a9foDGpI6l
 uyIGLBIHnkNjQ3I0jeNL0ZradCO9vxMGO0MXAhIpSa25rcjF0xllyrxEyJRPlYoq9k6DBQaVn0X
 UX8rFDhacsBucJLK6SXYTaoH9B/qyhiTd4bJp2bPACNfoNs1x8fKHiOVWks1gKXqqs200CKmZRO
 mJKOeMDYP2DfALk2oTCXmnae7K/cssXkTRVJi0/4L27/Dr3tKPHBn/dhCQZaPzDvk8Rdki6MZFR
 I6czrWH0wRJ4nqgMwtFEe4+GTOpSHVuJE4k5jCqNBPbApFtc0tLScCYv6SnK89dZWLU41QNWbCQ
 ddFYFR3VIE6Ia+ysnbU4u7tgbtp2Yl2GAuX1xfHlvQ1ZW7D/6/ff71xQEAUvlXcYOZFjbdjUqS5
 CG7ETRL8pBo9mc8bWaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> a6xx_ucode_check_version() maps the SQE firmware BO with
> msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
> the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
> still vmapped, and freeing it warns:
> 
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
> 
> Go through the common exit path instead.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
