Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985321;
	b=RAzlWUY+wMhOGueQQEG1bLIeZkPOlZ+jPg/DIq9IG4X0oAohm+xkl/EiGB+RdGZ/KfAj
	 pTJ9xIBqKRzi3nw7zACp7GuWxM8x5VG8IH7BsXR7pIUFP5LA5daoSA2e8ApJv3fUC2TNY
	 BlR73UZv4dVjDo910GRHfZiIK5gkjtk63VEcY8EctiPFOv94bZvROucrHqWe2Ts8Yw9s3
	 LBzj35Mi21LxhxsE+oinDC1aB6NV/PCR25aJiXMjpBOSiN4BtlG1KL1kghFDEEBXYLXHR
	 Kkja6VcJ0n+uXZBVoHBakJLtBexG/Yvz+1WvF/V22/qsh2Q7Fvozd/vmu8q17AC6DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
	b=plTJDx7KqFY2Y/obOi2iw0Gh/ng6ft9pKhCtK4HlOqeCXojElOQzm7yw+Ot+dwVNuzQX
	 hEE1T+yrpOaUkxFOIfgFGPG9nCf52a7E9hVqcmWfbc+/tc/ejmdVcggI/a90JSh82uzIM
	 TV1S8wIUMaInEw6iGgBeqpW6bx5GdbX6L1fervGLhCFIxD2iFieew3wa4lgHHfGVJti34
	 sLlKehub7izGIz7qNy+Z1rdJtM5DzCQZdJAkjd9hlc8tKPCBc65mcN1/NWGH/tWASrbLr
	 yg4U3z7WWi7Jh71fpdg5IQiIeIW575YWQ5IP3wbLGttLd5r+Jy7jRQwiZLgh8htyOgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827C4606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827C4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZs12019775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=; b=L0iqDWfwtfk1FyUu
	xNdLPtQgqhZyL7AoPpovOjbkWv1XDVAG9HC7nRP9WFLJQ88xk+KbD60zcNuqscoS
	60zyAY1Z7kfkUJig3FBtLqCCDx/cMZc7hCdGLyZ+rDz5zqW2n9ZKSxrwUhK9mabY
	mLuzuNlUrCwo5YHfkoY8uyO38LdqcT0Fs13Y0nmX9W/3Z1iUoVR1r9tu88vkG+YS
	HPXmbgUo+xC1dFPbvMITIEADYPWV+kOXUeTUitjS53Day2zvhxa56eToP2H55bjG
	u0dpKPynkZhJKh6+23NIrJXvvZBe2J4fo77ib38e1+FB2ijKXofB4XmlLLRCPZnu
	TEHb9w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1txfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a09fdso907236d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985318; x=1797590118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=RLvsuRs2xL/az9lWelqHy8G1cx1jfSLLpbcu4xqVVpwGf9pGmf4s/Or5m8+4u1TPmC
         Cttxhso4JziPRy43OjPV/TSrm7eSQZLmhlCak5c035wpJ8AyVS4+qOvP16JqSEbMHwzk
         cq7B6tcKr4m7v8Hq2hyhhofwvXEeX8756yyabE7pgIwXda4nvT3xtEBy4ePaV+JIkxXU
         OJAcra4+b+jVnA/GevivYchf8Ac6wzwW/GqiO0Xjqlf/uicTU2UKQAXU/OhdGtZzjXrn
         A66e/J7IEAQ/389iFjLhjov4yv5FLPFbvLupQdfj9DlderQlL9FjDzMTC4dRUQiZ2WBV
         686A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985318; x=1797590118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=YhINTZPtusAQeEjgJyphb6mJSLZfDy26HPuIAks+8wZvwjec6EJt4sCo7f0qfo8I66
         9S2b+0aY9uFsbrC7a7asNtQ/2wJrLIk2oHUsY+sRrp6fOVk/tUWHAJ8M8iEkqKD8sV7S
         DDkfTmcLKpIK+Vc0vkSb0RFHelAEMi2LNAPzapgVQUHBs5/Ri2Ju+82w7CTosGWrLjfv
         j3110yPQ9rSPqLpiL29CWdIQMvoBkfoofcl7A0qS9iziUaMjwH68KOpuHlkd7HHreO08
         kDCdbgxr0vxwDH/d83rro5GWcjiGoneU0KCnrDLQx8NnOYsSmMYCJwXlQK3oOApmjARV
         AwGg==
X-Forwarded-Encrypted: i=1; AL+hErGKaenzbs8IUBuGAq7wfbX9EqQRSdlIJA+Rzc8S0qCqx1BDSA3IRw5WB3HCsLy/hGgahmLIt8MPK/6wx1B3@vger.kernel.org
X-Gm-Message-State: APuU4Z98cijcYuemKyJXLOvFEiw59RdUOVtvysHveMQ3cXCO0n+5OUOo
	gm/ycgtoEtAAwr/CRFm8gsz3bkDgbrmpyxsED5wJzkoXmqJZcUHc4xquzN0Op9Bm0E1wpBb0W6T
	ZUPXvqbwVjbnk6b63NwjW2pvKIkIkfE/6k+6a4Tv9SHIPtI6Whps1yYukWqrEldpJ6bid
X-Gm-Gg: AZFdTZfQzykh5ZqCo6kn1z4AEVEn6wN8O6ZN0X31L5vZJjainDQrcH93g10vq2tzXop
	IwhrU2s05MyqBC9JgAVcK8lOlc0134krDnTRD6orJEygW+a1Ziml4yxnt3VGYYiz4XFudmGRj9N
	pZ3lPt+fenj41HNjiAK68JaMIUEg2F1o5t0LfBT3SA8vGuH5TmY0xOixqEal5uNQkGYgITCPjAW
	8cbqhBj30EtdOKxvT8/lWVnnRJBK9Jc8tTgykBlmLpzUt77N3VHAc4qayetvy5ptJhTJuRcBx5z
	ocYArPUYnaVEgngma7Z3uTpbQRUdTIaHKwV8ZL1Rc0DX8cWxA8AxI8srx4tXQra8mwhsNCU2YEe
	18LrzkEAy94CljWWMemCQxynTSwDRMJpX5uHTpH2TI5mj/5b5qqfaxfPPlsa1vD/e19a2ov4=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41995066d6.5.1796985318334;
        Fri, 11 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41994666d6.5.1796985317890;
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm65548766b.44.2026.12.11.02.35.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:15 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXwLLeeEh9amZL
 qfzVmd31Z0ZorZWRxJhSi7UIoJy21JhUjaKlRjfO7meVsunTwAaDKvLrfq8IQckCFD4I4ChYkRM
 t2r/KBtV2K4tLm5vBBm2b8BDQ7y2ZRdfVMRicj5lmmyp5HFwhNAtFUSsKUCScJ1zf3KNX7p4IQL
 NkOobdrjuxFxBLgnqaJhxKugwE+Vwf/r+vKyemG8h+iP3rDV/ezK+ltMp4BOTMEQ8L1M/ky+aPs
 Mxs3AvcV5X2YyKlg1cuW2joM2PFF4ZslEEDaM0nr3IJvnhVlZsHFN05dPUyaE/5593HDaoX05Vy
 iagi0H7AJxiSOUG2uJ9aCJRQfCUjeKdmh4isSgdNmyXGzVRA1EzfBnyiHGoba77Vsyh1h2V67va
 fxJ0dsNeRL/9yLqKaEbG2tg5AlCsmThaZsBKUEFVnohE7hdAGEl379Tf5alCri7aSZeVNd3cISE
 THiDo+uqc9cpCF0KuuQ==
X-Proofpoint-GUID: j9t_WF7VlO1HUEB0zCMM879IRK7dOaO9
X-Proofpoint-ORIG-GUID: j9t_WF7VlO1HUEB0zCMM879IRK7dOaO9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX0uEexy+x8QMt
 oAy93AcHJeMo8um2VHyH5NPh63hs0JKIZVndT9ekadZb0laARXJIo0bJYhraBJIn7SHSEmAUXy8
 1vzDB6bEyNvLA7rN3UtKkG6cC8V5G8c=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd1e7 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pmH0eLSRch3y0TGSWkgA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.
> On SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, which belongs to the second MDSS core domain
> that dispcc describes with its own GDSC (mdss_int2_gdsc) and its own
> clock family (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).
> 
> Allow the resets property to list one or two resets, keeping the MDSS
> core reset as the first entry so that existing device trees describing
> a single reset remain valid.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
>  2 files changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
>  
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: MDSS core INT2 interrupt controller reset

I'm not sure the INT here means 'interrupt controller'.. Dmitry?

Konrad
