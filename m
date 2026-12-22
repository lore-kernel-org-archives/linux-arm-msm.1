Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952980;
	b=adOw5cRr9ZGXZALFljmlKAv9+z83gKpCuIKfQaFB8OuEM98vucP2AjWnqlSzzrFUxg21
	 vR0pqrlpHiLTXgrXYjW6ftwVV7/RvEJCm8yqlo9xO2oTfLEoFmRx/9NaQRyjyvhh4EioM
	 /cYqhH3JSPb0OrxfVYNBap2vmHRp5SODrV3LSPA/GOWNcLfcs5obSIwmBaeWx3mxIMh1a
	 ZdzH+iX37fb4NShP+uk6LK12qnFaNKZaEUMCOdfmiiEbUphmf5qXoouZBJbf7TjxRyRgO
	 xiou7zQlR86JOrjg5l4PcVCuAOOFhRbcT9zu3v87/t4v3pkyCDY5sDqgykiR4jjPf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
	b=zVUb2bt7DdpXF+5CX0RIms09yyVawslPbO9LrQFSYc5KTBlX7LudCegf/pX/coSNWT3Q
	 3nunC0ft9d8mB13FAsP2KXlS9i1i2Y/akBtAvqQWM9qmY6SuaTcDEsbEOjBueBeJwXK36
	 jkyGF4zT2+SOj9WR3QH2Xnv4CJe5TWxD6jSsj73G+eDXvvT/bMwl8FtJUZdsEOOk5DGqo
	 betTpNVSsefCu0QquDaCjSTRZqrlvZtu+mcwsI5/+mZ78W/Yz0q51lvMbUDEuCr3qsCp0
	 K5UaR9fmfxZqsOflmQgL10gfFSimbmN+OFeZQtedq5gJygEi9sVpZjfdtBO/sNwqgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7268D606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7268D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELiMD3956615
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:22:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=; b=kF
	eWUCeVacL9Bklkb4cTINdDHUpF175MH8JtN2vzHaG6cwLflrxr/wMIiuwpqYyk3A
	2Y0YXrl+LQVxvx1rN48Alo8iWj8KA/CngyL7kj/dntDWEpoQYL9MbE68sXMGYexM
	0ffbLsBmYpQ9xYFKm3EuyN9ERPsq2AkX7IC/SGHgtup5UasypzRZMA2Vur/TP6Nu
	Vxduo+za9P0BOhVa8zGmtuSnpboHHvcVC2VoLBGxobP2kga1aR4AydHyUhVOFMfA
	hXEMRvW98NNBEi3dAqJHvtT3BnUlieiCIAwdTlOWQ+AfcggRWR912jMcfTdtEIrq
	B31fEIvEJNwHn3fHaJ0g==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugba4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:22:59 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-869553205a7so12350687b3.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952978; x=1798557778; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=VLAjN8KcL0XqBF4FNLGZQgbLWvLK+sTNwE9qp39ujzDslVgYA5UpXaT8WBBSQSbRkR
         c4pnSiirU1Q1+tKdzTCk7QI2+pTA5SKtIQyRfKiOW/ar96SROOw5YjCFrY1c1JyzlQS5
         HXhcb/lkE5mpseooN+EeYgtyuL6vuqzLVfWUDBtQuBZYwStHNp0a7oWejm1BuuJoblEY
         KldOxGYKA2faa7wVDTXl4Yi1NoA28jb9/l25QfdSg8hy0wbg6RUkiFlxsS8mxpnG3LqO
         LufAogFZk9mDldtBy/+NVcEiE58OMotpgZqJUrWfOl3qbrilm22BZxh4+43+me4TzQ7f
         ZA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952978; x=1798557778;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=EKU4caJ7wkHPqiYe3Q45xOZHMl27ICQ9DWu0BZC+DHQ1ai87NzVQW+8q+sLDMsuB75
         EseXHnlMENTMnauW2r9Q3RjrBESXb1PcnR5Mao3SMc4X1/1NB60/eI2U61ICFilwEysW
         B8ys8hI9OiARCBnIoo+C+nYMB8PEdN3yhyzXRj95KNr5L/8jQJCd5pFPs3HnTWbOEnyv
         QokZxS+tsPlinhRscvdQghpWpSxLJWbg15hpNGe9S7labFw0YSqw2FJOwNSvpTYThpM4
         YDnTfznC+btMFrELvfZLCBmvdjy+CZBnJ6DSnNnPLkYqr5BvdCrnfu3h4OQRV/o91FzZ
         n0Iw==
X-Forwarded-Encrypted: i=1; AL+hErHwXB+Tigp63xb+BYgr7caRIkrP+K/hzmoAE2Bveo8kR5wSC86wK0pav2g28osMPECrgc9JQQXYE0TclBxp@vger.kernel.org
X-Gm-Message-State: AB4q+uGMmo4YtqxLp7xLShpZBtYn3UKnYJFWqfTdZ0v5YpzBCXXq1VID
	NPFfoQ2H1L3G00em0DXc641cQUTJi7o3hLyuQb8L1jVy6CZI/2jA+FwKCOQ8bRP7gIHg5k1oxij
	c3Vk7PQJAMncTQwsnIo9Gwwlt2WiknQPRgFtxZH43VNRxGh9OmNFBqtVSTYFbfR7093QI
X-Gm-Gg: AZFdTZc+TsR/N1Oruzw6nls6X/MmdAVH/BjiQbtjLiEbpXWBfKhtOz7qEHylwgA1Hei
	n+8fDcmd6JQdVgrZ5XvEEL2pd3SnMnex+DBKxtb3foiIzDlUJb8Fe9wje2Q3US8lxlzRxzL1Y+M
	G/83DUUQxsLGUKpJIKsAyvzQajcxMDJ3oLZiYkUaShCA0inW/lHPcYms4OfAGkjvaYY8k7DL08H
	IWiZNAuRj5fpRlSaJyk+GEpCpmJTBVaSIploFgQHlvdA1EBrcvb7x9oVlJc+EAwLo5KLAhrOKEb
	jv4yQPZrR6yfMrLNH4PYQQpUDebog1D1y3oJYxt9/TX8CxNTBfK4/sTTSUYKsfzPGKLL7c0CCLI
	n6n4BR9I6DPwja3AJLWq2v/xSA8ekJcUpY8RYcK5VZ62TCC1wlU3ISsfwOUSLaziVQTeAb+UOOi
	Mt4vpbmgD8tAKWSl9Q9jwcWOCmSxSnkOOch/USXKY4oxXzfPg+e5S/4yY=
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844387b3.13.1797952978295;
        Tue, 22 Dec 2026 07:22:58 -0800 (PST)
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844147b3.13.1797952977588;
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5d4b5sm49649107b3.12.2026.12.22.07.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com> <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y> <179786915085.75427.12696942905916941345@oss.qualcomm.com> <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
Date: Tue, 22 Dec 2026 10:22:56 -0500
Message-ID: <179795297603.17988.15049690453539911860@oss.qualcomm.com>
X-Proofpoint-GUID: EFCd1uhWbH0C8XHQcUiwH36YQufmKe1G
X-Proofpoint-ORIG-GUID: EFCd1uhWbH0C8XHQcUiwH36YQufmKe1G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX4jtpuzkBGYYC
 b9o6j/PH8T+Z5LNrjs70LlB+z4FVDx/G78wcci9OxoMNO+iSkWmT8xGuInEoG+dvGhACLdaLvnU
 Il6tUXwjHKm7+lxCjDQeC4bZHayqMfw=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a95d3 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=1aiZZujFHS9p8XTvn1UA:9
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX+dWkT5AFbK6v
 REummw7ZMk2UA2NzrhNj7q3YLpy0PaMoWgtOUsU06LTjXieH75+v3HWV0Ek3DVJ7ckeAML7U2L3
 0iJEiNsMUYsDF7h95WFTjupZuHYyuleP7yl7WYfg/0a1mEiEJ7DfEYE0GZ8s5afd9cLpKD9D12y
 eMRvDjGiUEDAbS0JefUUJ8pAJB4TUKyTis9BrEtbvdNOjnd8kgyzSbIcCKR8WwhXhHnf7nYkmD9
 h/fYm5gglUc8EZVn98HtCXsP9GCB9Y0xw6iJhPz2aSJMUsNMfTks9GzdDDwwsylwe4ChRHOQBB1
 klw4UO0TrxdtbFkE42Gyy9X7fm0N+JJ1B8+VV8VI4Lr1MRKR4yTZ5pBUYkcE6fs4hJufh2gr2wI
 9qqYeMwc21u1fn6Exlizg/nXyTKjka38eQvF6iOgX8OfZp4XIw3qG2cUdxHcVQQzhHdXw2gikFP
 OnylkUf8ooApgBs5+Ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220045
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 10:57:11PM +0800, Shawn Guo wrote:
> [...]
> As it fixes a hard reset issue, we may want to have Cc stable tag.

Good catch, I missed that. I'll add the stable tag and your Tested-by in
v2 shortly.

Thanks for testing!

Tyler
