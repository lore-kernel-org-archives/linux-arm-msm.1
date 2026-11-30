Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017847;
	b=G3cif98wokqbPjaMEawIgEcFy46WtuY7W4US/PMM8nZNfyPo1cFjjHMj4/JN5IqbGg2u
	 Zh4Ev2GkriZoh60ei92KH+y7lu5n3s66cxbt5qnrl74eKEgiGGCxo16XSBxtIftK32ErE
	 f3p3l8PIcxjOspAGzwAhh0iypKmiLgjKasAJlTpG6xMbxSPLwU6/gDYcaiFghb7Y1A6+d
	 lzCDg3Ktzj6pvBKPF0zK55ZkVjGfXczuBmyeotOothmJVbLqcH1oUNhO+A2vOYiyX8BEC
	 qbHtrzNi7P38qy8p4H+jFJs+Qkh/5Fta77iOXvtCPPvBnqs2+IxGdtJUHpuL/Fyqm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
	b=J0zL2iXUJgB//J0OyibE6beKcvrX8TehNPNfYtkDTUjXNVaf1L3wRNxQWTGBy812Xq9f
	 69RnT7c3ku1atH3Cngm5oYJ2PCBZ67gi6kgvAdTc+Yx3BYLzawSS+9Z+Z5flthU6kCs3B
	 3mno6X+eStKxAQ+1Xyd/es4VmRVJXXfvBPgjbxywmo3dJbADPDz38k77K85pZson+uE3v
	 bMrqiAGY1XALbPduVMzyptRA1zAyvJ5qyGL/Rq968VypluXc03KVR9SliOt7uQQYxujWA
	 Z3Ep5WJaIB+uPFXW5DVfuhNIB12ESyRCypmofliQ3E/L71t8tklaWJT57foC8IbRqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jh/AKdrI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MIFkZ859;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F1F606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh/AKdrI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MIFkZ859
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GaG71152383
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=; b=Jh/AKdrI+bjlZZ+V
	WV6wD2lP3xinhQRTH8EWHQGIOPSMBfZ67VA0PF/pzZsiRQ1KFjDjTTWWZ/mLyc7C
	wxYnr+5YqNIBCV5DrghSqdWI+Vw0GiuxGNKhGJHRyWB7vmDaNiyxQBbofYEtY6zF
	ZgnAT3s4MNCWcyqLTiQWL3KoiFcpBrytWuobTDr3Ab8l7LqBZd4JBJg+hUhk2Njm
	7InZfkxfqQ9qHbT3Usy+vwOm2YmUcVwHVcm8lXJ9t9QJ6McePQcuDNpY0bX2y+ix
	SbIJr2fVoY4n0cqQoXaYdu46DlvpsY7LPbCJQElm8swaMbzebH0B/xJ2B7iG6GEU
	8C7g8g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqemsr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so2216501a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796017845; x=1796622645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
        b=MIFkZ859FNiTNoth5PIW/v5O+V+X+Vl2AtYyg+BMK2WqOtix61Kx919o3jiwRa15GH
         m4rQ4okxb0UySolUsQzVISpIr9ISu/4QwiZ4OzFFYbn7wXQx123w/vw8vzE3P7mbgGXi
         kJV0+ZZzt5jvjblilYeal12KGDLAmbh4DT7dyvnpQky4E8Puw0rfxUQ2+rfv5UX8xPOJ
         qYFRBpIR9ewRDCfY4H6ezNJDns6Rc6OKAM14T7z/qjeaAQABo35KN80MF0eOmt1tkEtL
         SJylmhmBWBv+QiVxXh4L5xhMIe/23ocOlsdjXxBDjXaKIKbMh4umqi451dyGZ0QzYV+0
         Smsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017845; x=1796622645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
        b=lrzwJ0miaYwQr78/eMJDzZvlnJuNWULcpPPLvUtmRpEJcvvJudaYHgIB288QnBq39j
         NE/T8DrVx8zNKp1QIjmjiftiBoHMluHFdjlQ2rOtXzm4bL5A0smBEgxToqvEVyU5uWmI
         4/9sBBAFtpxtBG/QzyymQO74L2G0+qHrbJcBf2k4ZPT/X7eIAdH3kIM+B3rrie/67Ba+
         ZZQ1gdSGhwkUAuE66HEbGoBN4b6gmssuXp2P23/YSgnjCHtNJkt3Moplj4dv7ele8B4s
         G2lVNQb+S4Sf9m36054v5E782cssSmtlpyYfAi5nowKsOvDtfbKEv1Ii/v2+h8oUgs4E
         g4jQ==
X-Forwarded-Encrypted: i=1; AL+hErEi0VCJm3ASlApXVjuhIeLEgAgLkWu5ouNEaRy1n5VRud75d5qvBNIEKrowWD6SPTtMViL/SPHZa9ooyXRu@vger.kernel.org
X-Gm-Message-State: APuU4Z+lsdCbQXpwO24PG+oJ+gaVSL9Qr49e8FvO7/mJ6CK0EAu6HVYV
	FAOi7JbAOpK9YVMXxC/eF/fhfWqcioUM450FTebe/xZri3G7blLCklLWZtKdQyPbIFEYF+E1nXp
	RwxkVerZT7sTDykRk3XnIkCIjvU+naBzm+6ENvr2gRbl4Ymdq/+1DShhLWbKiZQEy87Hx
X-Gm-Gg: AZFdTZc+44lazaMzHtw0opUuONwmNnVlkOY4haOBPLThX7VoKAZgMwDmVmS036hYje7
	ajDXr6FWheP5bmNmDFfCTL6pfzFpdvu2xcnqDiQMzauN3otPm/C9V+uQ9zKWtd+KU1PLLJp8oEz
	ubQb+e7Yh7meVeSNFS/lBx6ETXTkZRcUwKBZggHKgKnmurBGyL0/ALH2s9BBrQxAniErVqvDf8r
	9//FSfY1Kp+yLu39TqRlt5Vyp8xRcC6jOctJhFaJ4JeyI1i23jFCOQjLoLSgFqDstMVGHdlsxt9
	G73eULnp7BrAKy27K6ImQEERKkZ2J0O0tELyTn5E6JOhdtg1y+ClI+oEVoNvifyIhWVTeEuXAb5
	l/1gwdjpKWyUuaI8l+bGVhXMD/+YYBzzCMarTc133DzcrObMkyoVOC9MH1UuiQoMETSOO6+A6x/
	YpWePtxtZCsVcLCKyAj5nRSPWvrJIjVii7eAyFbj4JSD4weAh7vINkI68aYwEt0Kff+GKkonX5A
	T8=
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr31816826a91.6.1796017845350;
        Sun, 29 Nov 2026 21:50:45 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr31816806a91.6.1796017844861;
        Sun, 29 Nov 2026 21:50:44 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm19895125a91.0.2026.11.29.21.50.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:50:44 -0800 (PST)
Message-ID: <cc59003f-6a43-48ba-b784-6ca3c39dcdd3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:20:39 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Don't mask shutdown error with
 SMEM lock bust
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com>
 <4ef53fcc-77f0-43f2-a01f-2fb097d1fbe1@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <4ef53fcc-77f0-43f2-a01f-2fb097d1fbe1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WpTUX1aKkcMk78FhVnwTuWt9ukhPfDKl
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d0eb6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_XPyvEA6kmtmL__hQ4EA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: WpTUX1aKkcMk78FhVnwTuWt9ukhPfDKl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfX+2SYF5B6ifj+
 w3LmH7CMh1naUvfl3OF/5E08z4KkcLna+3csIgBMlgnNPgLmSQMHV8RN8i3RLYzGK5JW0iN+o4Q
 LmbXMe4GiT+g4WvO09vN0vQzWjm2F++AE31GeRE/jWxQ/w0GbmPPoAkcGnBGty7+/a+5hHQRhxG
 2SVEXRZrpz66QA7xDTd1dufcwVXWl+5QzhegUSwgZhwsGD/G7j3MfE5Izmn4yItL5Cynw8K19Sv
 OOcbQw0lxtqq38aWqH+Wz6Dzam98Sb7jBqfe3jT4Pn8wmyoyP7D8CmAH86E1XK+DtQqKDVWL4fs
 /Ow6B0DJA+0C8K1O+6NDuZU1qlsPk9/fPAMAniFrCo1f4pi1d4c/BC8KCWx/yJYrWeapDx92wNV
 U+ufEW8SMyvxzjLCjHK6ydl3cWeg6U9A97/eg0K9oWl1JSg9Otk8mbgUKPA+vy/JjIGks5Gp1za
 wcv/kDRAP5Gu0SszvYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfX3jtOaRLttbnv
 qKmuyjbBXT3awi+HWsc/o2kfkC77UjGFzJ6xXYRIApr9n8NEEBGRBxm7LRPmcUg48MK6RKfmCIv
 tGFqWONNwu1zbMqFTKtLTBwvVZRHle8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300023



On 11/27/2026 2:58 PM, Konrad Dybcio wrote:
> On 11/27/26 10:26 AM, Gopikrishna Garmidi wrote:
>> In qcom_pas_stop(), the return value of
>> qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
>> the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
>> above. A failed shutdown is then reported as success whenever the lock
>> bust works, and the caller carries on as if the remote processor were
>> safely stopped.
>>
>> Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
>> qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
>> this one. Keep the first error and only report the lock bust result if
>> nothing failed before it.
>>
>> Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> Assisted-by: LLM
> 
> This tag is obsolete, please drop it (checkpatch should warn you if
> you're on linux-next/master)
> 
> Konrad

Ack, I'll drop the obsolete tag and send v2.

Thanks,
Gopikrishna
