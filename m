Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639711;
	b=i7SXU1H4WVjO+fZTTWc/GeyEcWeNuV/UQqngG/dt65ZGXOS6n7AqiJ67p7i1Fg0vRmco
	 7C0Z2JCVT8hjUns8cFcuuAhdQsyzJhsnCxr4tPHpO+clcgweJdD1L2ZoLeaFDiYu7+c6Q
	 bXDG7c2mdKbpuT5vmm2ERoWRHZVqUpYYKITYSWUE7e/MkvKT/tQJe6Q15DUqaClTOQNfW
	 3UBPnZh2LfcRNYWybb91XuW4AZ/Hckeln8VEsQl7RJmbH0E3dq6XBAPY9Io6pkYUHK9v2
	 otXDnllfET803M5v7Q6fbkMwnWESxYpuowoiv8Dh75KR5tTvYRPwI99E9S5hPlAI+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
	b=aFPG7OJ9NDb3uWmgco4g60NvUBz4lS2s4PgfwxOY1K06XYITHY+u2FGwdnR6rVubVy+Z
	 pJFa59GWHMZXMjYQuE+Gojoo/QgD0UAUj8ilFyyuDvaswZ1JATkdLtCzdx24qu/pMVA4y
	 gxXJ1n/tybJx+nShGNenlTFc1iiCGCmi+4nLGaFB/jMYRnqzMHbHs5R5pn3S+R0P0xC81
	 5rCv7aMjZ8jgF+tHoAfRI5eVdAaYKqvEbtX/wseedavui2m8lstekhJ7oR+uKGPVk13g5
	 7g68buDuNBu3EHJkMbCUP8GrpyroC0IIZoXuOvH5a9CWf+E52e2Mqxx9JCHDEkKTZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm5BwyZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ijrlKSRY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0DA606A337
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0DA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm5BwyZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ijrlKSRY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR76c840441
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=; b=cm5BwyZqvD9fISRm
	m8nIv3NsZk5vfWXDy1KgV/zxs/tDd0P0YoexHMuqVpLspCoRyoy6Ogc9LK8UOOSf
	pQxdbu2gk1U+4y0aZNht4xZes7T1J2YN9WOfIrRZ/qgOuj/iBvLcFF3zNQivg/YU
	BsTnTzxpWlVPTeragz/Zd1ZgEV6oLSH/hYILcqFD/gbBQP05LMa8OMuE30YMPTNV
	qD9iAQ6Fzr6BO9n8SxW+6LJ5vPGUca6giNM3Sm21NSw/xBOm1vBQSvyOq0Bq42K0
	PhH1bw0AVdVX7aD62bTWFoagoHItCVKEzXbIKFEroKUmNUN6Mhj3WtmD6T5FvuKs
	WDAGtA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h299-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso7037161cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639709; x=1797244509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=ijrlKSRYQm9iF1BMhbWjpa2QAjtWT4qCSF9iLUp3p3B/gzWty0SDtYjAs+nh7Fyz++
         ztat87BZaupaWNHKGmMdNyGCmzL0/kndm5VLRBeI9aYjom1rvb7bfSoBUnsJz3nynggF
         Ea8AUicuaJ0FSpUxNrxxtPKVkwZmIxDhBBbhO7BygRkaiEP95rsxLkG5m8aQI5IFHlIe
         ymjaqWvyBv2uN7OfM/r6s3hJLRvBgq2NNk3f5cLAWybENmCj9LiRvfPL/B1Dih+GXeku
         L6NxdB2+4EzIJhCe3JWZRAtLmUAHjOqPgqcy5/Drw1/QMhLaeYaSN1TogGD59KQh/GCM
         uz1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639709; x=1797244509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=BEnWzu6R7HgSr+u7ijgdHj4eyezUvo+t6I+3fxdCRGpYsaKUUFqxCm3ZNTTicZ6o6t
         ZDbWMFEl3GQHzlkPcx/DI/jzQt/H1Y2S5/8FSxLVtdhg2Zet4gIlK03xyayBZCSOu79f
         +uy7Xf8mP0VRMo02dIrXloGXT5iImidfdCEVs/6iYPzr+y1HBvRWcHKfRwAJYozXKWIP
         fvyV96CFmZ5qD6NzSfc0NKmHzM1ZDLWtPiY7cLsA2kkE0IRTckjuxWfgLrYVHbYIXi2s
         Q3X9MCoeJK/KP8QfrtvrOpDbVWmKbEtTSaifLH8Rxes1rYcMQEHfVY9h/ORqHt5JLnBr
         kbDg==
X-Gm-Message-State: APuU4Z+PmKp3FqUEuXw8rDsHZqTF0f7xpajYH6oUeOT2WGUZW1Dr/73t
	+ExKMxTQ+hTp5lAzJGvgkLwh5k5GWEHA9bEZDIesWNmxDZv0juhef4+0QdcLLW0kyQ9qvWSl/Ah
	PoDTbLFZaBlq9EGrtzRlxMcClJj3VOtvucapAQt44QCKvC2liZ31wtv3KSvpL74yY8FuS
X-Gm-Gg: AZFdTZchUulxUXlzAro0DlGSGsddGEpF13pqYkLtGPE+HoAD0EGUZt0oXckFpOgV9Ep
	IzrGuoUuchbXApuQBQ6Xf5uDXFbV0WBUqeBBW66u5MwQJ4GE4tP33UA9FKOs0eYtxj8ahXtm0s3
	pWX6FszywpoNLidbwwz7AXInhBsZPi/dSJkkGqsHdjKIvXWof1E2jTEJll/swiqR8ZUNMDIh28U
	kAES4fvppZc1Q+uEPyLWF/rY+0I3kn7E+Ay6cpuTJe8cZSgqHypJQl4ey0WcBCb0v0BuJPyrRH3
	Giif3QOIATBJmOacP0vPUoWK5T6phXQ4IdKnNRPSl7W89vQ+Vnz0/NEHBT1ZiQHk0pwwyw0ZVzb
	LpES88aRFE7URLCm1RiawG89dZn2B0zietmWf7DlvAtpoVNPvfKnWyUKfqMkqu6p6kHU8MA==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr80519021cf.3.1796639708613;
        Mon, 07 Dec 2026 02:35:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr80518821cf.3.1796639707980;
        Mon, 07 Dec 2026 02:35:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7ecbsm412829366b.40.2026.12.07.02.35.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:07 -0800 (PST)
Message-ID: <42cddf69-c4aa-4397-9a02-f3144577747e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:05 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Remove
 pwm backlight
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-1-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-1-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX0B+fSIqymuPv
 B6QQr8Fw2732RKnusO9SoPs4pTm6BN3uLflR1WtdK9ueipUZBpvKl/sky9jbdLqdxLrEAKcPAxr
 6AzxzMy4wOy7fXd8Lw/QFW2GEvmYnB2PVB+M0iq3jz7FVMUXxqxZAB1prxMzqo3r924p+ozemQP
 ChjlyUHFMmqq37TXDtpZVwtgLQETDi6ObP9uMmfmmPfBkW26sl9lmMb/ycg2C+FXSW+t2u1hDaC
 yZqfy9TtaxN3RPFBNtbxfXML1RmhI3TgTCteXbkJADemNZrhLK95GOASXKYyakUdn64M/5G82Ey
 LAN5lxlmUDQvaiMYlYdbuJZ07ncNST6+o1vGI2ML1PTMIxvNPl2zyXBTNgPveaPvOl7omqR78rQ
 40W/hsvsvdClbd3p+8OhV2tHqRox078YyqvuWg+xa0DX02CadI2wP39qB9Q89ctRh6ZZcbqCqwH
 LXK+BySUkpTF0pccoeQ==
X-Proofpoint-ORIG-GUID: 2rwXgx9vvuhvHzJani9TDW98WD2lJw6m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX8jOZp2ipTHO5
 qsaKscWjJO7QouajBdgwtq+CxHjDx/MOXAgYsWk/9poKh6umkxK8xBL/grp22qvVnofWm+MW6Ry
 5PEgsLMhsypzlDzMyQ7Q0eX4gtr/fjU=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168bdd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=B_kPHPQ-aKPfKzfxQ6oA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 2rwXgx9vvuhvHzJani9TDW98WD2lJw6m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This device does not use a pwm backlight, it has a backlight controlled
> by dcs commands via the panel.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
