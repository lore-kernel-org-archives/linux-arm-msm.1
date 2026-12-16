Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425197;
	b=qbQdWEHhmtHmOZnvz3VSFmGEnt3biz32w2nIdAN81wJUkNwKjkEb6sxmR2eZC7AmMOKN
	 vos4fwBO8pFpRmXxe5tM5H5QI+tZBSHgkrGtfd69+wtgkm0ilDAhM/x+qwVG9n0J0mUy0
	 Ekg3u+Dk+81gMQVHBWiwYzlasNNeBWNQbwm55H6MZOGlz2Hxjq+Y2vOnlvp8K2PDAbIdT
	 u0mtW7ZEMLmS1O/M7DhGJyiAc68k0vayLgJ8EVLVGIT8A+8OEpZ5sHWJit+1bv0MM81X6
	 vdFFrjfkx73DS2kqJBRfto0Rk0kAoFYhdYoE+HpW6ehWCW93vVFPJjNo3y5HxFeOZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
	b=JPksAcY0JNv42bgE/t+SD+FCWK5yNTsZWLoJssJcH2pXepAGlK2fM3bbmyRRzHGmDNYe
	 bQ5GU3Wg7F/FOh5BQfP/rgDVM7lizPhZvHvyogsFxvcJtkgI9jBFRtwZipTBF6P+1G+7A
	 zY3ztcGQ9CzHn/H1+PzgRFhgH84hN7xJDN+iIqOP+KmSOMDjUPXUqbJ9VcXBHhVfzFH8Z
	 x47k6KruZzVO19Fzk13Pc+kCLTl1Y1AU0pe45QUQPhzOl9GNrDMy4JqLu9K+qnoymNyvE
	 1D3rMVcvUsWVFHnoyJJ1A9j9z4k2Zs4WutEJSGee9IRwr1TaAlc5M8KevHM1VCXG40A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nr6dHh9S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C32606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nr6dHh9S
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMgk2030862
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:46:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=; b=M2BJgORBHEod1VfD
	JCvKpS642InM74oMdDq5QLRelyRmPJY5J04A+cKvz/hnui94/dIzFhzlcxdrLvpO
	Qn7Z6H0SPCbJDkK4W2fHftWbDrbEe0WOGDiO8hGYrDwmjC6K4fR+WFY+ftiN5cvF
	7GgwoZt3nYHNEoMKw3CTnAyjmHSchywdgp5lSuyqJloxsevkQyWa4dVNFWQA1h8S
	YyjJ0RyBvIdU8q+lnjxMQfv/Tr9JLI9ZA3nlJBM2P8Rrh6MSgQljW+cngqF3aoG+
	iAIaED2tOwNCqjzOGgZyVvA0rjt+zQ2Qz1HBRCRZTAAq031NsbBgj4Oy5ncvmHVa
	OTs7Lw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjgrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:46:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so125809e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425195; x=1798029995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=Nr6dHh9S4gj6IvM38G+hHFhGFGn1k8VoIPgfwtCbWmhIR0rr3xCiTxIHlKKM0HgauA
         Z88aAPDh5DgEw1LwZJrFViEvUkEc2WPnspUykJoEIXu0qFqKIVsf0Sl2+Gad6tDjI/yG
         k1GzntU4a/YuHF4O54ekvJFaGpOm0qu3NnjwFfDgrjjp5AJJOGyMfFW0OW5qVRAyDOD7
         /Xmb6Myqi6ZAzmVQzzstjCNfymyoQEXnfq+SBomXIWp62NFoZ8/xsXfkzCdxD+DJtTkL
         hDovju3bgm6B3g7fdPdv0CWWDhGq2uSbNZujQvgB8UBjbm/axzbLwGfZ1y218pn1bFzf
         PzCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425195; x=1798029995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=2QD4wND5adJ92CPIaJI7k6CaWESzrfx2hJOQqtzF/MNJ1NU6iZjSguPCepArV4bYiN
         0HWVelBorvQFCwQdkzp1JNFhJ+46AMeB595O3EqtUfTqzCQ2Qw/XyFrY93OcS0kxCjB8
         9I5CxbLLoFen+zOwCo9lmMHpWoG/CLVat8pmrYU7Lo6hieu8GIfE7fBJYn2U2lh/mriw
         iSKXiEdBs8vFmzSFCKm5Au/efEDgeryZYTeKxgxlwu919oZEsQX883FK9YOagGmex84T
         gDkSQMBMYj+M4DNpKUXVWHA0pufyumQP8erWCRXBZa2KttMMdeQ5BTJdTEjbmfZ+mX7i
         yF+g==
X-Forwarded-Encrypted: i=1; AL+hErHejNOlABrQyu7eAtldIun571lOEh7n8S29liSrbdGSBTLY6J36Ug5No83RTSCdHJBmI+1DOH+AT8l7wMX9@vger.kernel.org
X-Gm-Message-State: AB4q+uEpchypX+kdNmw4jmV2MAuCcq1+wIsXKi+z3Uip6/vERqMej/6N
	8iO9Z4CTa0uDV3CIWj0N3ymIGZ/OhFX8pEG45CjgpdFrcSpqThG+qd/cSM/u28sWEHVi80c0Eyn
	y9BDPWGsv4nbSjcmc/PnZHzoyEHy+Pz3uQa6eNp1GcX780BoGhCBIWdR8+RymG6+eTF/W
X-Gm-Gg: AZFdTZcTjYnRPdtwXoLNZ4rnZMl7IXnuBaCmUCmBV+pybHFMt/ThWWraiu8/atj0Owr
	3uMlQtUFuY1qOqcl85FbBN1iZZc2Hmkv+sNzpY+WnNmiZ0Mm7+m6SMI99G7U3PuISZcCX7rY3Md
	yQ/ZsBIfcAEWBwl/ZL9PuTkGcO+a0GOk1fIWS/GQPyFqkU29vF+XAh/KKXXY1c6FHblEF7KG6Jv
	B4gL4EclvscCSErrKjF28b/psteAWpfOCXHwxpf9K281XZl7Y8cL10clXkepuGj/ddhayYZMP+E
	+xPXP8Pc1pvtA05DqpxRnYhR4UppR49pIFAHXW//FOnM6qYd9PZCeuWIGEbgjRQX4dxitLKD3Tq
	mcTrJCZJ9fdCKmttBytBdf66JTJjf/h/a9s7NVF7AjygJk1k5+i3mN70wjrakgjVC5yuPLiFSak
	3G89H+KA==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491211e0c.5.1797425191176;
        Wed, 16 Dec 2026 04:46:31 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491182e0c.5.1797425190700;
        Wed, 16 Dec 2026 04:46:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm76285866b.29.2026.12.16.04.46.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:46:29 -0800 (PST)
Message-ID: <71ba4285-5b03-4cb1-af69-842e500fdac9@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:46:27 +0100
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
 <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
 <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: A_aq5BmwUo7m6DCnKaJ_cngYzIZUnM9_
X-Proofpoint-ORIG-GUID: A_aq5BmwUo7m6DCnKaJ_cngYzIZUnM9_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX4b/OnEsQvkOx
 /5xjjKtnOz8ExldIqU0njVXvZdjHs8QK4XLfASWDgm+rT2GCPwVVmSzxd9H5E5NFvbbHb1p9fPl
 Vqd8c3MAoHii+YST1hxC+JagHseI+7g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX58i1rL2vOQIP
 BYPDBdepo01A9ygJ2oKB9cf/oWFYucECQV/SBYatbALCk14ziS9vihL0BpVRhuj96piAi6MOEUh
 b3c3ezsqg/74fwGNsjPJNphthC8vnXxNdsI5kkv/G9m2qGAAsXjdgL7Y+ZXiRCUZn+llXfcOJCm
 g2bt8E8gxu5QGTMAo29cNLSUIDXyhnH9xW1znmSLrm6sJ5W4QOLscWkcW2WIfua37ld7DO5YT2J
 0Awiugfubp3stYqwJZZkRDZ3v3WHp/9fVLXyoLkvj5m1nbiIFEpHe7j1yACsjPGBXRtN4Ol49gp
 GwQwDQDr8+SkqSB0B+Gh0y4YzInGXSiuz0Hf/VWSkqfaLVOXhQTcs5M2EiWfBOUMgB5/tsCwG4s
 BT1mHoGavJqVxpay/rN4We9wEGmU558djo5BMhcI4Xi5ATHdjZT82oIZMk0+NpHLS20OJjqmYIV
 5lstTg6J9JJ0vCBUBbw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22882c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tmxNvHPr3OEICiotEFMA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 12:28 PM, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
>>> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>>>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>>>> supports, where the secure world owns the SMMU global register space
>>>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>>>> secured instances, while the GPU instance exposes its ID registers to
>>>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>>>
>>>>>> Add a non-secure programming mode, derived from the downstream
>>>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>>>> program the global space at runtime resume instead of calling into TZ:
>>>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>>>> the downstream terminate model). The stream ID map is per-instance
>>>>>> configuration data since it is not discoverable from the hardware; the
>>>>>> SMR index allocation keeps ASID == context bank index, which this
>>>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>>>> requests to the L2 slave port, as the downstream driver does for every
>>>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>>>> driver never needed to touch it before.
>>>>>
>>>>> At this point, would it make more sense to retrofit this atop
>>>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>>>
>>>> I'll take a look.
>>>
>>> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
>>> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
>>> depending on the firmware. But, I guess, if we ever get to that point,
>>> we can let the board select the "hardware" compat string.
>>
>> Can you share some more details on the "either" point? Does that
>> depends on the SoC? Or maybe on revision?
> 
> 
> +               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
> +                                             &version))
> +                       version = 0;
> +
> +               /* Old TZ does not manage this instance despite the sec-id */
> +               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
> +                       qcom_iommu->non_secure = true;

I tracked it down in internal Gerrit. Dated around the end of 2014Q1,
well past the release of msm8974. I doubt it shipped on this platform
in practice.

Konrad
