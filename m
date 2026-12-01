Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135806;
	b=cKGwdqjFuriVFRZB5XebMDFj75oiJzoteULlDavJzGKhmfz5sHY4WGFZ2QNFx4sHc3pC
	 PXXrAV61dhoZAtSHgYoOE1CAnAbYOFG57B1jBhSXTw69EvjQibU1yQ1KGqpa8l3jFrXRQ
	 Gwdol2/T94JglV/HtVxcGmxfxzdueYk6vrLzSe68HncEYRqBEU1aWy//ImPxu6WefqRgK
	 4GwPvZuU0AUxWoduzQ6RZ/L4LIQCg5rkNBFaAHRZVLVSqx/unxiuQVIxijdlYtXdRXL21
	 GmGgnpYSX0JQmkNN5ck94NWMPK7mFeLtjz//OuF9DoEs600Hqw6DFgqX6hkZzGyU9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
	b=FPNMrovHGlqIxOHmgq8R1z0dfyi6KIq6sWXTYQrG/iWI2FV8S74ERsa4ORaNvFW9N+J0
	 0l/5jbAhXrEMLYQjjVsZL5BZAc0o+ElRAhs4THoYW0dZNl7TqeEzOQavTbeaT5mH+XGbc
	 37u7V2YfwtZAm/D3LwQEsS+J7B20aetxkMJ0/B2z7UKwcSK3QMAzwsRYFLk9YPmLCJuI9
	 rqoE8t0jX2ZpWFbGY9DExxWlSMrlvWnSQcdunZy1pkMkPaA7uUI8M+vF1K3BWfArKh0Gs
	 IHyqxXHLt/m8QuzrqO2yNV8dENoSLq3XZeQjX3Zvb7bGUnTudCymvu5dcmN56Hj0BiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=We4AB4Il;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn6pZ0VB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA00606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA00606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=We4AB4Il;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn6pZ0VB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1XfD2072100
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:36:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=; b=We4AB4IlXD57/gfZ
	Zrj4CYlR11lykBazhZB5gZb3EHtcZ86flSsa5Am2OYg3uNNsFqCmiBP0KPRLcxRA
	6Ta6u2S7SLhFJXMJn7jXsO2LM20jsAWyo4KGh1i5107I2qoKvKShsCvxnZ3eXtlq
	3S3BLX7y5GQbaVy41LO6Yy7zvYU2zEXMlOUfry0gUQw74b6OpiZadJwifFCY2Bj+
	9NKHdY9JPf1vl62n5u4M1BRrJ7EEINbiiX4ptVx6MUMIVnkGxRnWZcaFY+fG+sYq
	E054NsOuG+MR6GPiRvipq0c7JQUz3XIn2jTDt/a55Yyo7ugPIH6GtTWsUqCoFq91
	7ilROA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhw3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:36:45 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so698824e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135804; x=1796740604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
        b=Zn6pZ0VBbs6aZdDnAP1xZFLLogkqb5cywucaJfgUPZ4fASD7kjwrwikNWjxdqsUPt4
         1lE0sZGQZj1d0fWAaYtLMnikTUi4Zi3Vzum45A46OD4hjrQOhAOXg/umuagw1b4qaJgr
         PEja7lzUQfJvS46b0PYSiepsM74HpyGyKbInU+0EpZo00+rPMul3Sn9FvNXZ0SZI7TQX
         KqgLypMpoRbFESFlr4BeddwQLGWA43CtHaO4ib9s+KzON7ma9jaHjNkkjXVPLZayt5sw
         kZuXkTPfHvivWkArzwkBD5OGafhlhHj6sdDJf9gwQH2RyYjIzvWznHq7BAIHmH12rj7q
         XgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135804; x=1796740604;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
        b=ZaU5kKKG3RXQ9fyIXA6DhxkmdAferQCYZQtT7xAU5OK3RMiRbJFlivY01CfoNU+P0m
         LstLaBXAibZUTMG7Yv0F2njzXdGj44i+drefO1ETVAGiVjBJ48QncZSbKo9tX0e7YuJv
         gM5ZFprArp7kICrQjcuV7YHCtgk5ySsGIaY7z5mpumDSswLm0h91sAtrJz7G9ngv2Rgx
         iy0QvWRIrrlYfs0robSldCuYEqLHqSPi66Nu9HL4G4viFD5GKqV2u6/zTK0YIdhFmFS8
         mzGaWVW2gPQBJ/1o0h87AZjO1V7yqFtinxc+QlrA6r9Tm/BFB/7u3/Sr021d1mA9FWdo
         avJg==
X-Forwarded-Encrypted: i=1; AL+hErFZAewBIrQo8nTYPwu38a8Z6w/oBb96QG9mGM1FLv6IWNm7YV19Ce9tolEiIdoFv7odvI+ZxsrLs8AKnlb0@vger.kernel.org
X-Gm-Message-State: APuU4Z8WZnEaObKYqFgJB6lfkbsbwpXibMc3VwqlpYNPzMC5Of1kAI7z
	1IRA9xV3sHDe4j6eli/9BEbcCB+7De/LXc3cNY2JkO3ZAXv3Qg7foi+7TjoN+yOvWb+eA3VDesg
	T03GPOVvQNsK4++Brselw0aQFJskeJzrlEquI31lFqTZrS8BK1Xc898Szt4SvpEfQ6txA
X-Gm-Gg: AZFdTZdI0r5vpwsJS6OetxBu1eF1HrlQv5fUzvZPA9zctiuRn9EHDh8TVX/wadt//Ea
	XwdpxURGQ/KayA83z8cojowWQF594nSn3G/l3oxz/BVaC5H0gFguXnNtudu9mljVQHcIfB9wfRC
	Ug5/i8RoVa8WaKpfKkkVcaPVuOKlqRrajPoqIvzOyQeq3VNZmWVCOn/IPUuqgEdCmwtdDfw11cI
	kZunw1IN72VnruyJCtitGD12qtEIj9++lW6o3vYOCSt/ldzohSC5LRXaWJX97QDhry1QUjKFwvF
	UT7ARkvcb3DszpUlawqdrKQCL1opleJF++Ya7IbFLv95Pupk7IxuLlLjTPm6T2qKM4cwxq/Q7JM
	vKzcRPcEdMQK/soy0QnSGlRbO4aesirWttfP7WbNFiuBCWNiks2Mdp0VYxMOpnimRyN7v6A==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28623315e0c.3.1796135803907;
        Tue, 01 Dec 2026 06:36:43 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28623270e0c.3.1796135803493;
        Tue, 01 Dec 2026 06:36:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1277486866b.22.2026.12.01.06.36.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:36:42 -0800 (PST)
Message-ID: <460c07bd-a2c2-4f73-bd2d-a12584c4976c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:36:40 +0100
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Prasad Sodagudi <quic_psodagud@quicinc.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com>
 <20261110-modest-significant-ostrich-8dd408@quoll>
 <396403af-1505-44b7-bf21-8c656c64c936@oss.qualcomm.com>
 <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
 <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CWTFCBVAjckLTcljIA2OOtnze6xlVd6g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+LIpVIMyfCdw
 yX/Yrk/fNtyyobpVOMtjoB36HhAmRWIRCFh5QFJ1CfvmFv7eju/sdJjPyFzelyCjtgyVtjCfIaL
 +C50GMdI2pLSqPLx6UxT+A5MWgYfyMzGWRFhQtpi/BigD5srYBUiBBvPGPnDgyzHIKL8LSoqlhX
 z4DmKp/1d8EakYVvrY+QPHTIJx5Te29FR6U0NaZd29m8C/tvHFp8hfNH2QBcPpK4GwXdG8HeVAc
 oj0RJoiotMESAOg2Ahd1juxFCTUtoGPAzMdPepBNpS9ks6dVxi22WHhUIDhwocAZ5RJ4YT6iYwx
 rDuRKDk1V74H1Rygg6ubraIWHojIWgDaWwOYiwngqsMPvI4rTxPsHR8rbqvziKuJ0vigBUzxoX8
 oPKST1NXOiokUb+WEtfQYkY9pcuH+ity9eGsuPXMX3W+/zzUW0WrAu47E1IUNpqssVZo0wXmklZ
 oc0UDO5szYntLWgSdTw==
X-Proofpoint-ORIG-GUID: CWTFCBVAjckLTcljIA2OOtnze6xlVd6g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX/VH321bSnihG
 YOBMm/UlPoIIkQ2+ormddit5HC+9NQqxe0I+QicLfvKC/FkshZ/SKcHWr57z8kriO1ogakDbH+e
 m20nsQcIqIAeHwtpBaXfFfcx7g5xouE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0edb7d cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=LKUF873DJDsn6k0zHAUA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 2:31 PM, Pankaj Patil wrote:
> On 11/25/2026 8:02 PM, Krzysztof Kozlowski wrote:
>> On 25/11/2026 12:35, Pankaj Patil wrote:
>>> On 11/10/2026 6:58 PM, Krzysztof Kozlowski wrote:
>>>> On Fri, Nov 06, 2026 at 01:29:41PM +0530, Pankaj Patil wrote:
>>>>> Add "qcom,remote-owned" boolean flag for egpio capable pins since they can
>>>>> be owned by remote island io independently of the selected mux function
>>>>> even if function is non-egpio.
>>>>>
>>>>> Presently egpio is treated as a mux function level decision where as
>>>>> hardware programming guide(hpg) specifies it as pin conf level decision
>>>>> i.e setting egpio bit is independent of selected mux function, the
>>>>> driver/apps claims the ownership of the pin if it's egpio capable in
>>>>> case of mux function being specified as anything other than egpio.
>>>>
>>>> I don't understand this. If the pin is not owned by Linux, then simply
>>>> do not list it. What is the point of listing a pin configuration which
>>>> should be skipped?
>>>>
>>>> Best regards,
>>>> Krzysztof
>>>>
>>>
>>> The pin is not owned by linux but is still being used and driven by
>>
>> If it is not used and driven by Linux, then it also CANNOT be configured
> 
> It is being used and configured by linux for the specified pin function
> in the dt node, the ownership is not something that's expected to be
> exclusive for egpio capable pins. Each gpio has an egpio present bit to
> indicate if the pin can have non-exclusive ownership.

I'm having trouble understanding this too. Please try and rewrite the
problem statement and what use cases this patchset enables. Maybe some
tables would help?

Konrad
