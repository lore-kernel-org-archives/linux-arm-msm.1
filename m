Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209869;
	b=xfWaXLFHTNgPUfMty9YuLfMYRsn0lItR58zpwi99MizpqEy6Z6hGRQGxbh0iC2z0POPa
	 Fo2vfShQEDbGtn73KKsuLgXH5d3vP0R/Y1YcIJyq1uk8bVaSwaZRrFSycmrBAC3kSaRtr
	 jjn9CTJdSmXAGKuS9kDG6fxRFZu1S0zmvbOU3Y8QDPXcjGU2cvNyqp0YOgMxbnDtstSC2
	 KWx8tHzwculRWbOG/qmVcSKjt8BlHN8bLx26nm4eRjalQz7Bm320DDwdkr2gKTYP29orH
	 NUffRK4PicihIyPMNtcr9cgLbdzI2MMtUAcv3Y+NZPttve3Ma4QcHdeyaLyXInSCPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209869;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
	b=cG2A69M0EQKPL+gq/F80X0Fpa8vLufsBhk3qtcbNA8Y9t3IXd/2Ak8ga86klR/NnqA5F
	 j+gol9cK+QpzUYj8BWqtQpG0qqVoYhDOR2+Tx4Bt1NpFWcphePja43ZjJrBuUlz70Cxqy
	 LqjlRZtnhcFXM/xHfmozvDAOlBhzrmo/2e/RnmFM72MZ0lkumc9+WBvtwFgFz7svS3ZfA
	 NOM/TA6OwujkeG02c1vQy/+hVt5mrfGL3c8R9ZBOCbgEMCiqdlx0Bjikux1psxYNgCsPx
	 VE1Q1pk+Ye9aDgNNoNCsxIUh5PXs5IDYQvbCx8Rypn7ZKJAkpopU54sGKwlgWDhMFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDEvRnHC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUu+nHPQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B132606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B132606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDEvRnHC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUu+nHPQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2c76848572
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:11:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=; b=fDEvRnHCgWk1VJe7
	qsdbz/kGe7fPU8RXGU/cwptvHwVAJ65YvGIJYQGTYvhzmNNdiDqpAR92mZ4Qz7hu
	Q1Sq+r3FfvcYWduGb/3/D1n50R4rCTNodVndl/2Eg3RmuJrP3NQButAOi2BynUSl
	4S9ABSJTkpSbSXHZHSIlu0YxKIvUSHhGE1xFDHk0gqb9hqNs5qQjswdDp5DPX0TK
	HcIAiyYvnUNE0oDMFYCIkdDmD8qlEN88e4aP59x7FrDxoKTIUPxde+5W2DKiEkLm
	eGBGyD1IQTr4QtcsLiU7lakrdE8ZHu71XUk0eWz9vwzMB0IItVJfcZgoP8dvoUCV
	HAPDhw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4301b2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:11:07 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso7134955a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209867; x=1796814667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
        b=EUu+nHPQCNe/w5JTeADLo0pgnotncYUXWr6FsBKuxIkQlUcsNOkgRH6bbmhakMc46Z
         n8oyuZDntyOlFVs3XYa5r/LVtA6EybU38RqqVeUkXijpiH6G3DMAi86n8N2o2kMN2OcC
         ULcosklBi4B+64q+j/x87Yq1MOhtDGg/H9Ryb8p1o8gUn8nO33NEhBdTQq9WJuMfpB/x
         XWQuCtRvQ+p1ZIgq8rY6tTbE1c2NIR12z/Mwvd4htLpmDsmoOD+2rI0D9i3NQuixo0lp
         UZSPJpVKIAbbvktdkcN+rvuuU80sHhHGZ9haC5TCQk3pyh62VbjH342YGC3FC74l2+mu
         09vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209867; x=1796814667;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYbk3Ilf0xL5pBTNc+DuwnQiljm1R7MX+/MMpK7fl9A=;
        b=H7ZxSIlg07qA63Npg/6dc0X5E0bb8VsMde20hW673VLOc9XBJYlFFFVM1usrySlJCZ
         q/r5uYnB1KgGf9mgTSLqYOpD+kiIVbVwVuVyeSBVM62gj1cHd2/a/zkEhbi878YeTg4h
         eNKNTWV9dlwXh6QEpBoO0revW0sSCvlEh/6UGNEiFqvKMIK7cRR3RqX5SnxQPHu68mO1
         PQknqOeKZEcUs6k5n90LAapErLvNAhfzCtFeBfn+eL1qUc3zY/oQ+oWI9Tt/+Th1Ws4z
         zGguyzqb4vHFwkJdBLMm3sIH0vujmye+5sfOUa9ikRMAwDkQj2Y2jED6tlkIysO5dEjL
         aj4w==
X-Forwarded-Encrypted: i=1; AL+hErE62JjuUMV4lXrN/gmE3PG2M/FYt7ovsEn535hEM+p5dyWADl4csyBOEFigl4cuy95cRbWkYb+LZbZSD8Rj@vger.kernel.org
X-Gm-Message-State: APuU4Z+QmmYY54pAs8mS4cnQDZdEY0javUt1Ms2LiXdX3E+V4RXJNTSL
	ieoUk4At+3w63O1kARN8QwnshI5ezTFv0B6Tx7rParQXSANnT8JAPkMmpGW4cYQvGH2LYLPiggk
	CTV+zpvDrYOqO2IqlS5RlSZL+0fZ5aVDolg+Gm48UvfTLOwElKNnTb/FTDEY/ecwi5IMY
X-Gm-Gg: AZFdTZdx/CvbuNstdabQ4nkCGpzfEXWEbaojqegW1FKJZ12BazCvODqhqgip1h2r8nL
	FeOZ0nCrgitRB7N+qRKHjuiSJsHTBiUldopGeo658icZ4hjHjd5Tg97sU7u3AysXL7o16EizBvW
	imcLI/Mlta55FhNli9rS6MqX3uc+Ml1Hzd6fsO0KhD5dQXOM5pX0Aiv5xb8WJdV2XubFzj9hSdi
	lTOWDWW1yZlp5JvrnD8lYEGOylp01q+p7KG+Wgc0efCR4i+9eqAcQxCZ2kTe2WuFerrbBn2CXiw
	nnzQ4cdk0Ao5/nyhbPCSqM+irh2SLtMIzJurs65WGoAs3f1RBhVV/lmXhTcwWvSnzXtz+F7Jl89
	U5mIJagMo2bKUO5IEBWKcJ1zV/1bHV3Ja2uO9y6urwK9VT+bkfydX4yDij7Kif1AG0KHHNGUtdi
	maFO6stNjdkoAkXdhgcdCbNoTuIJxDrBgFxScVHE2xcqa2
X-Received: by 2002:a05:6372:a70f:b0:3f7:b6c5:bc64 with SMTP id adf61e73a8af0-4014e15fa3emr36177482637.79.1796209866725;
        Wed, 02 Dec 2026 03:11:06 -0800 (PST)
X-Received: by 2002:a05:6372:a70f:b0:3f7:b6c5:bc64 with SMTP id adf61e73a8af0-4014e15fa3emr36177450637.79.1796209866260;
        Wed, 02 Dec 2026 03:11:06 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:549f:f7e8:96c0:3605? ([2403:6200:8872:d30d:549f:f7e8:96c0:3605])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm21706492a12.9.2026.12.02.03.11.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:11:05 -0800 (PST)
Message-ID: <93281c03-4ee6-4378-ab57-1c58f8dc3739@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:11:00 +0100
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
Subject: Re: [PATCH] soc: qcom: apr: accept packets without payload
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX2BUHZxeA1hSg
 JqAWICCb9x8f34M61LRJvomRJVdRN5SCM0OdpAz88GxL8KAvKpCjFNamzHPSYlj/LjtHmoj1Up9
 Ahe9mBxH5UGbMqaIWZ32c02FBhTX802IcuhqxsirResallrMaEizcgIPWX8HhhdYwyWowyby9Ab
 wCRrlU6NrdVDvNHJveV1NTBbQML/I7paTpd/FROUpUvcOGj8isMzWYPi/BSVQBHAz1GG6LTGzxo
 r0afLypquoO6fnquQYZ0itHUUOstVco59xdEkOsA9wxO3tnnMlPvdXCSDzkC8RhkXiNJxq0b0Et
 Y4M53mTpVC+e77i6/WnmUuMB5qLvsC2r7cNv2FGldQOh02gskascDfryBWQJbaCm2CDF8HcJdwC
 qqNv2rFzwNSH1ylvHTxcP+zCHSgtW1lp2uyFbn9MMNaf6AIwbavgbX0vAqlCZw4/+4GWcGfv42w
 tM76KkSSgN0sLyeGNrA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffccb cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=bq7zxi6rIkZPHWc0a_sA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX10dMOjyX3f2I
 0nyb/HHTn5U3wiXzLdxzTP4esWWYs3E+x6+KansbuqhkEE2eeEzeN5Zp1+rwZR89zO2F9kz8Sjn
 e8J8ju0IQ9vPr/2J5pFhEuwMFP//dyg=
X-Proofpoint-GUID: rH8W-oJEZkU1WYJnAOi7GTye9CvXQFbY
X-Proofpoint-ORIG-GUID: rH8W-oJEZkU1WYJnAOi7GTye9CvXQFbY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

On 01/12/2026 14:15, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The check added to reject a header larger than the packet also rejects
> a packet that is exactly as large as its header. Such packets are
> valid: the DSP sends events and command responses that carry no
> payload, for example ASM_DATA_EVENT_RENDERED_EOS. They are now dropped
> with
> 
>   qcom,apr ...apr_audio_svc.-1.-1: APR: Wrong packet size
> 
> and the service driver never sees them. On a QRB2210 board this
> happens each time a q6asm playback stream is stopped and prepared
> again, so the stream never learns that the DSP rendered the last
> buffer.
> 
> Only a header that does not fit in the packet makes the payload size
> negative, so reject that case alone, for APR and GPR.
> 
> Fixes: e6f64f9b76d5 ("soc: qcom: apr: Reject packets with header size larger than packet size")
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
> ---


Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Although please fix your mailer, because it adds confidentiality notice.
You can use b4 relay to send emails avoiding corporate Outlook stuff.

Best regards,
Krzysztof
