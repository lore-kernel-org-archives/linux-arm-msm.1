Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720819;
	b=Siz2oo7NeB8Iaxj1zWv0zYaoHj74fm+MimCCtMNPVZRiHTNWNs3iSAH3lS0au4YTceFX
	 doEYFXEoUOH0vCgw56oTZ1ckJ93U3FpKoudml7gmjL/F9aBAfKO6BiTuqRBxSCJSEb3Oa
	 f+wremIsndw9n+j/R9zsCbHH7Zka3ZZ20TqZGzb8rrjC0NgwMoYOPKgxO9ogPRZVQeghl
	 qJZdWt4gSj4AzmhgKvxyrMvh41ZzM8bMMEEBN8kd434YRo4n6eNub2rzeUU7kB1RKVmhL
	 f7BaO5KhcmRx4XQDaoT5f5I+g0zjez42SWQvNV4qlU8dFX7LRGM5q5nHkMuyLmxuijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
	b=cyEULD5BpwEcWsw5F/scIDU5Chgn4LQE13veVhjgIxckUcC+9fNKEazFHxPKU78pOBwO
	 LvzP5RlcpzRH3S/gwKQG0wYTR5gT654Ym2/89p1UP3i8caRoNR4MxIyfOLbjLhTn9WWTy
	 dbz/1oSgeVYF5luOtJ6bmAHgLDe1JKrWUpdbaFRp/zq94/gl7j+cqj2hvpDA9kH4qiEVH
	 lTviWMDiG2j1r3MQnvRqGPWdN3VGYigi8xsWY+FpDtqhc+p0TbOnhJF6NgfImFOtkCBuo
	 nQ0UaZXnGprsTBeOdFULqnqxPeORPJ8gLfwY2vbSArK5Ny6WjzuN+jeeDVcweUp/hZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jP9WsA/p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30B6606A688
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30B6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jP9WsA/p
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtCR91766032
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=; b=YTL24Z+tJI00h/A1
	14dAzKgEf7QwuALB0y+oHAw6MkJDeyUYIa5AQpoXVOetqDvwO2LxIp3m65q6jmUu
	EuI727dZvrbCygIuIc2QPYSqx7X7xRp1sFC0PiWVsxvnpWAyEhdQkU168ymR79M3
	n63RXsZZ3DYmmEvXkPj6qOiXF/lYaOT1nH+lqbOaWD4s0HPav+NVnTsiyFtTkerp
	ze6oDsSO45jjF1dnWUoqDzTPHQkN7potoMI+inniPzHLk4iLEzm7mDfe2AHyi0ac
	n3hiJ6uyQkbxK+2BaTt6lm/F8Efs/lXChiEhJPi7HszaxXZHDTqEgXOd8Gv7BgK1
	tNXR6g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3au47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so10822353a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720817; x=1799325617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=jP9WsA/pc7zmuKEdnQsnwpZd7pBhReXFxUm+bwVobGgh4E9tjza7+6HpV+lKjmAUiz
         Eb//Ega0ECq6QBHeHEREfTKdRbMymx5bAzduZRSLjulTAu3CCrSAHSxSYBVrlWn2xESV
         IetDyJrplV6dROCmZILxp8NFNnhbI9uKdO9NtTzaMkzqjs9N1ZQvkp/hG8o9itXHiWlL
         7ntXpSYYBehC0yMX4dilBy6OTiDtZpYQDbNSzVosK6eJpbg6R6zxUcupCH3Mkb3X0BRO
         rBTJgIFln/cPEm7ust+CJ0zCup4keMogRbdrZsoMJPL6WazqRM9FwbURVf7V0HEEffNN
         IN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720817; x=1799325617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=ayvsjlUTg1C15GXNr0BcGPR/yzPw/mzd3AFHE4uJdOV17GV3A9sxZ02lkxoRA31E9t
         EOy6cdfirUgO5v6uSqIir94LAmEdQO7AImdfyqpwunSaz0oBKjxom9Tb/XyF3TmbPCt3
         16C607gcU2/y16QjMUZh22X2aUtUA/cEUSUfAbjFogsGKw9jfvIlHfmcZDGyfA8FsUyS
         VhMglgwfq79loxHjpQ+t2tvQDDGIzQzOWfjmf5uGX63pkDTJoZobplbNn9mzRepyIZuE
         hQuvQnm9QFjiM6OxPIZ9atlIczL76KyvHpsKiF64JfuApUw36b3FV7xJ0oxaqLeu3/wB
         avpA==
X-Forwarded-Encrypted: i=1; AL+hErFSzOIFiBKeqowhoAFLAWFJ5gLdqXlj2wURfUVNFetUvckTDOFsHD0j1XJZd8oiOuKgq0e0duTogtqrXRji@vger.kernel.org
X-Gm-Message-State: AB4q+uGmX0ppqbizNTcRaLaeTXzvYZZlZRq6RmXOJc13Fr0zW+eX8xML
	a8r+lh0oQf5BjyRiINQGNRykFziTyWGTP61DLPjMPvcs4PLpxNRkWpk9VbcLkGydvL+4Yd/eV15
	WTtI6n+a1A7wqZj+2j7NuqSQbxIkwiIeVOpiHJ//4F5FZ+9xCKuwxMoNgwxxM7byh6bhQ
X-Gm-Gg: AZFdTZc5KTzvyOTnL5qC87J4k/u2+2Xy3wEw3y1kzDpD2ogAdS8kDZTAuZBSaEB01e8
	0aTqOcfNzy1e/ImR/UTrea6nCrOjuiysMHqA2i71yTbgUIuoJPVcdSmXo3HGoMjZfIoYciw1Bzm
	FxVuIE+jJipR38yhKdfqxC0SRNIk+9xI/pS2JldtJSEh/BFGSOcS/6tbB/3rc01Jy3fkQvy6M+2
	6BQ92DlDNkrnmD+c4zwemcZ9yZWrGP1k801UkKsPDItKUVJOw+5YyMkaw6FkdmQi5nYAkrGTYS5
	Hsa1+a0C0Co5x72ZODvRvcnozbJHmRB3VtVO8lpZO+OJ61EAdHx3M6f5ti6KDwlIEjr52vP4vYR
	QBBgCcmR/HTqiuePqDpSFor/xUtFjqg4QKqHX8IalIXjwBcgCEQfIiO+7eJJGSGDpl5TMcipJ+4
	0JKzsTfURuEO8GD0aXYJyKctBX+qjKn3bucXGdeR+Wlbp+Trd2mMVWreJDmQ4kPj4F5yqvGg==
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392983a91.43.1798720816593;
        Thu, 31 Dec 2026 04:40:16 -0800 (PST)
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392960a91.43.1798720815955;
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm58170726a91.14.2026.12.31.04.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Message-ID: <dd093fbc-f307-484d-aded-93d0997c9d52@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:09:54 +0530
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
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
 <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b364d31 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=P-IC7800AAAA:8 a=h44Fa-ZMq6ln_qMONWQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX2CWiv7sunf8Y
 qKtP2wnVSHM0kSG5jrEIvOzsCLwF/8+mg3DOvLyDJgdQvZlxo6geSMXEfY4uMRmE0K/ujIK6gAx
 NMogxozDXtv6T/8V/EzRTjuKthGpvN8=
X-Proofpoint-ORIG-GUID: 58p_qszS_bnsBNjJpj59j8Fk1N_OSz7D
X-Proofpoint-GUID: 58p_qszS_bnsBNjJpj59j8Fk1N_OSz7D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX3G8z1ZocUYMC
 kaa50hdr5gJSfhgttEOWjdsu8Grl3O1yFMg6O1wU7DcPFBtH8o7M8jfFy3/Yq9HqZpR/Zb9KALb
 88jqR+IesJUCA6KRKJktX9YQzAqN7PLqGvVNH5g0NXT9JjDlx831k9BmQpPoozBXpekCHOFSveT
 0zybjTAVqUC63aKeXCh1hlKNXCpf2EJK+OyVcprMErOQuyRyDIiBKwpan/DUWc36LIK6/eXn3xB
 sNbDfWZ/yUC6yOLUJII9oWNuImboNK/warzvcx/HBv13cF/Z7qI4YFDxucIla10cN9cyr7RmAk6
 cSOzNdxgixlo2jdvVEAsmplWohntxkDdXj2YwgWcT+WrtSTtCy9yDlZxATTwf7DYNusB8WupxNG
 5qJIURlQ0QcayjM/Zt4bkQVDeuNiFIv4oGaj8OlN7L48u1cpnIw+R8whu6yJwUOibHu40YLS2Qh
 rhhW8g4SBTzm3i0e/pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310050



On 12/31/2026 3:58 PM, Krzysztof Kozlowski wrote:
> A nit, subject: drop second/last, redundant "bindings". The
> "dt-bindings" prefix is already stating that these are bindings.
> See also:
> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23
> 
> This looks like a syscon, so why this can't go to standard syscon
> bindings?
> 
> But OTOH doorbell sounds like mailbox, not syscon.
> 

Thanks for the review.

Agreed, this is a one-bit-per-channel doorbell register,
same as the existing qcom,sdm845-apss-shared mailbox
family (qcom,apcs-kpss-global.yaml), not a generic syscon.

Best regards,
Ram Sargar

