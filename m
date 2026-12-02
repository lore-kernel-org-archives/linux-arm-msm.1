Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204899;
	b=oX2cWnu7E43dxrJzEBfDJUiXDQpDisBq5rVpMhh+tP6P+zzpoOwA+acaDIcVN6P0Gg0L
	 y+5Nou6KwH2vyDtVOJFSrXVisZFFdfP3G9Ry17IsenKt6mDgk2aCf8vm8MqK40JrptoN9
	 SZkOwFQ3JIq80JOqXMmY5Tr/1xszCYPQqr1x6BJZhOb7/+5LJ+G7h5nILe2QgSJ+sO7lA
	 EvKADeQnZYDnLoFSIpCaNIB6kqgDqWEt9SBLUWG6iAIZx2JuTTRnW8CJaXlv4RPlCtERU
	 1uOiZtSFbN5KzHHD2Lbb12XO367fMLtwdbLbW9C+jsmM+YlkQotm8uQQ6hraCfEqsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
	b=QZI/OD9y2AbgZ00/hOM5AdnXJqDdrZ4+r1u7x0YSRJqqafdJyxODIF4agKkXQdq2KoGN
	 N1KAlBiBCVIPTpBrAJkivSjVkI0MyGWHts7X2YxSdUob3/YMMiUdE7x0EEAZDCdhJivfC
	 460Tm8DliHh/HBFo8Qx8NPGUZx5+H+ZhquE+28rqxkgdFfbCqZKLFC82N6kDLDJh9kS7c
	 ta+BeFvqxQzuae0jZWKmTELOu9H8QaXZwE6tOGZHzsTJbnrtsEjUqMDiodHu0H927zNSz
	 eek9gy0MiIs/VD8M7VNiDofW4chm8f96DrozLRTwtYD54O/RsWl30QOfW2lqDVQpHgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT13XBs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D44606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT13XBs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9nq018892
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=; b=afo42ushPpYBgUta
	pgbSfu4zKqiKJGPirdY67F9dT6DTSGJii5QUMA7jzultoQNxjMq0WjS1HjjCkRHr
	uIbWB4xcZwh5S9ItnB8iCm9PIQE5AGZy/devTnmXb6M14C2qA4WBSlwJVdMQ3eGy
	zWFmTtKOR5zCf6PKs27+tj8qPzFy1FqMkju+h6MZGnTcs75Lp7M+LmFWbNSfafqS
	yddpfJvQJrsOb80Sd/bHMNg3s8kfKC/pPeaMAPnih3WJDPD0cXrXQKG6lLUZZp1V
	6uobLBBVjntlUyBWLmx8NIRM+br1TIJzEw/+V6BdCrYeZLTY4HIdSkdVtR2zBBGl
	7+R6XQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0av68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:48:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso33773691cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204898; x=1796809698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=MQT13XBsrpmNoh73OJVgGAZ+i7g5g5nXKrO5PpYb6SQvbJvBb1qhg7b/cc7Ps17Psc
         DDbvzAEBZ6Sed+W/jwWjK3dATCJYDma9tjUfCebwD09BaQNV/riBC8GtPxNEcoW9MsQD
         cbPOhFb3uQMJ/nqDmGkA9HKMwY2X/O4YgmDSCC1wueZViOjPZRv/Van2XWswdFvzXnOD
         mfA2fRwyYKj9SNpDho8UNwSO8d8364C3Z0So7iBAb67uvJBi3rDFX+CDFb7X3lnVEQCX
         tkp0q4OXQDSgjuFDIkuxY4FIJV+DDC3GF3NRaWorXskCNft+hXCgypUJp6hZNUYtqFr9
         txCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204898; x=1796809698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=H124jhxv247CjMu1QU/tEab5XBLh4vJUwtUZkr1jrhhmLCU+YxOogbyuiMPfo8eTS8
         eTQ7xPU6Ol6KVPMbD85mmvJ/0R3oYuordytfIfG8+Vn3EvlTZGIq2cSd/fPDd1HiJ7y+
         w0cBQ8+lCJaj/1dqe62pZs7TEokT3ONkurL1VuJPLj1z7lkO6uGIv3N1jwBi7t+Hm5Af
         Eg5wmpWgxQlVBIMu7nVBEVeb3fBcr60cDbU/c3hsaC7uebK4H4Z3qMBGjFSaJOz+ZSok
         NT3aQJEI43cgikCBXHc44qvs1G8s6NLv8RslQSmLtTsu+Lc3Q3qAZ/G5yQAQGAOg+v8w
         A6+Q==
X-Forwarded-Encrypted: i=1; AL+hErHtUWXjOOnXAbDHYcHBfeSnE13D0kgSIGydiXO6g0XNxclR5LqG0mEI3z2ZkvNHj71Zf8IJxwKE6l0oJgoo@vger.kernel.org
X-Gm-Message-State: APuU4Z91h1CcyoQpaFQ16c7Q1NUaJHXt/5KOl4vBt9NcsTMlfYYTGRM9
	KlJOdvMwK2jLNBubjLMAWFGIyejvpu9+1fula5OFEvcprG1pwxrUIXekD68FVdPoVrDkF7n1QAe
	CB6DWjq8CISJsSLASE7pSm1wNG4Ptl1Fj7L3Y+nPwrG0ZEfRWlzI+xbJ2HrR55pr0jet9
X-Gm-Gg: AZFdTZeI9LqnTogS8MDgoG8V2IieyysbDXVlTFJNADuCzMyLklRDCOeWu+p+HePF/m9
	jztOIw11E8W8nDuw/kGm4nMKPrLinZdRpBJ4m2PIrKMr1+x22EDT9h7MWrxsxLdQKGKKdezMtLl
	ZYLmHxOcYwSzS+mahok84c4JrRvnEYysJaTI7+GCrNWgAwu2fS/VBqAz3kQJRYS5SaFt+p4iwS5
	lBGEMy1s0m4RsetiLXU9QhMDU4sy4EfBt9rmx1Wsnho4XrtCHVK2xc40tPesGV/Rlx3ElRu/fin
	pNi9WdvVSyLM2FW5qsWd95nh+uHE4mdFgSVb6iWa8IA9OMZOYuHDAdIaXZI/QhwlFS/nH8jh0/8
	No5W3XP5ySYHMy7EmjF34nPgmbovJ/RKsdCX2unalskRJ628XPa/m23ZXHTWjrTtK8/g1VA==
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248686d6.2.1796204897516;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248186d6.2.1796204897067;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:16 -0800 (PST)
Message-ID: <dd7dd6c4-7989-42df-ba45-59e5ad966ee3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:14 +0100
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
Subject: Re: [PATCH 6/8] pinctrl: qcom: maili: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX9ZiUnz8CGaDp
 FX1iBF2WuuIUMFAE4G+MmNHWdDoEVWkVacErCYbQrU9KfEaRxOk1EEoFoFNbOIOu5wpzpl52rHv
 e4uEtsMFFY6TFqFSupxkUOFIcVPrrHJ9nBtxVoTbZtm2tdN+uHhq7NzU7GYDjuH/eHyzulEEpUF
 OF91oN0x3ROaElnnKOHAILUicTvEXKok75QEwElxnT1gEfQBDTir9r4hHw5yb7ycqOhYwUkou+q
 cfu8TQFDolgoiREMvXVdTAPWZEziSpasDkcuSUERj9NVK0qtKb2fLIBG9ps5aw0i7qeAuZ+Bs0N
 pldouC8mMaxSfnq0lnbMhjVA427D8ivKHuaRI5Cdf/fI2uaLtYJG/V0ykvAfGrST4smSqvFNHQI
 3WzW+OaC+2eN7a8eI2avf/4L+U0IagLyNJFFfrZGcNBVkFFXltFPT1MzW8P2Kg3FnJC1pbjBKQz
 yECEe1sWL8Am49Ek7EQ==
X-Proofpoint-GUID: JgLczmBcJSP43CoEF1PVytNr_pfBmcn0
X-Proofpoint-ORIG-GUID: JgLczmBcJSP43CoEF1PVytNr_pfBmcn0
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fe962 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=slVYLcRlSQjKEEHK1cQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX/olte21RnQo/
 Wj+OWcn9nlTNfS8haXv1rp2Jv6RlzA+84nkejoHekSy+tjEDF4ZyKpDZCKu5uEQpNM31TSOMOpq
 Wrjj+UNKi8K3hwDuYwbmNzq4vudxn3c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Maili SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
