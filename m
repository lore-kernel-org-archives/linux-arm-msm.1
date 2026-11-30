Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032153;
	b=Dkzz2okblD3rQwI8C6s423+CjIbqK0G7rnVVC8SeWsaOt8PXZDdEtfPruKZiKXJkmedn
	 iFBeX3OtzFR0gXanVYf7Hq1CRuqyqu9nTSDYpEegfkcIj/S78UHvShvXhzZWz72Y7j+pU
	 NDaaTS+s3GgMNaItCoTrji6Dfqfoq5d3scL4UpeuLgjWeAimrrnSSxJoCFlzORXzsH2DQ
	 jUJrj8qGlz2xC5UFJcpiUniUg69tTSh7IETK4HGtHcDxCQS/tILP6hcA/5Bp4drnfyGwF
	 8VTw0/y+IG4if/OcBJNIPyWFC5vqTebs/dtZhFKwQGnl8of4eNFHJFlH3EmW8Lrdilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
	b=cfl6HRZYSLqcfbF26aOoPJ+k2aHXuXd+d8Or7+XKY+zBUK2cxeqce73ShBd/teZHSiB6
	 IRnUuuC5fQ8lxQSalpbGbARVFcl6GQQi1W7i0Uz64Ai5L+jPdzSF5iGtdr99ppltTivS7
	 QP55Ot5G5TjI23nuPfOL2eqUT+hCmF8pwL8srX3P4GLtOWgJ2hQyXNdOS694/gjbcqJac
	 GdAm69yQgaS8asOoQAgrkn6fiOR8WXKHMN+8d10mMQ1Ok2qMBR3N1L1tU4HY4mK7pCWxk
	 1Ruz6CCYCpYvrRCI6avbXRJuPzs8FzqnsJwIw670P8lc4ZQbdvfjlIP17Xmkmt93jUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iC/xr+RO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6934606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6934606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iC/xr+RO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6NY3018078
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=iC/xr+RObjiUFNs3
	Ahr+BvRXHxBroV1cE8p7jSMI4Rjts1OC2d1eXdd9zH5Uubh72AHMCuuyQgi3oRdu
	nJm/U//R2UpY0mQhewPFf2PNt5C8Vz03TBRe+vgxSHxn7a2SkP14EGIpbqoeNHRy
	CfZTlWbFR0Mv/FVzL1lfRS2p8hWw/+Xt65/IeVbapoLjkxtO5K96bfPE5F+cLVuI
	t9j5vsMY4NYtcd6xkG0jtci0J32+1icZrvdb+ZhLKeUpAnPiIXjG4Rgn+2zo5aiq
	tR0dVu8TTSE9Xm3lnqUz3jl2v/qr0iv+2hT0JQ483l+4B14mpTCLVQSq5kcGvPJl
	dvmfow==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so94773985a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032151; x=1796636951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=diS4A+2gQND3NTupJYcEgOA7eJZxD4xa+teOzdiEjEypHIjfUVs6Ja46tQOqls/d0M
         eCjZwms9ibmpZSCroT7iSMPYTL4Zg7ZF2D5vu3k6WQrx5ZQxHZz13VlhCqnvZ6vaDNUm
         2FCCpcyE4yxGtWBlnSQJ2dyqQ+3Q1VvVYA33ZKEvYAjohjtMCRzSzoXCiw/KpUyRtkHH
         GbaBnXUSYOwWK3gW+u52Kgjln42vq5xvM8lxL5xjSMxkywbcIbTYzVJI6L3zPaiC1ayO
         0s0fvF1LpEN+uzRmMomDG8jPwQdXy6JmIrLK0pj/tTsfOShUIAfAjYMfzuiW0LhAH8Kd
         Ugqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032151; x=1796636951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=p33P2U3w06Qozx5yaWtiyLpdElbMAsMh4crU4txdbujZBKa66209uknfctjX1+cIXi
         PUpafodE7f8/R8uwAvvKO6o9nCesqW9b8gSsfNJxMz4aamR7fGCy9GESvECPn/2H6tKQ
         FDeXs83TlQqoCbCLd9KRYlXSCOQoKPUs2w4xCMEsBlMQvh4j0f7B8FcjXym8k6N/kP9F
         w2PcTKS8ZgqwHXbkn8zmnJ+yEPBQo+xXQXSG/heaJTUWdBo0Ei8Z8UaVbEM0kuCsNKmp
         Rmv47vq4/1cSBqDwz2TtlUM6q47vIcwAUplVVmlyj2uLdjrYsJePKDmDAhN2lJysX0bd
         d9gw==
X-Forwarded-Encrypted: i=1; AL+hErEPc9jYFWVa0bLZzDMQvpvFZz/uuDtoGHi58YdQSU6z9fLPE426lLgmgrJiv/gC6lYEYZgfmfiOQimWghWS@vger.kernel.org
X-Gm-Message-State: APuU4Z8zpjQzOzXe6KxR954vqcVT9xqgHXbprxM/nnDbzGfiBOzhwEMJ
	6tyeMmf8zKCI4LGajEHr+B3jf2IXgyuYZPqNJAxNZIAGX3Jz+n02yMVqLZYRNazHHwvweQY3g5x
	EjzHU9qYqTG/lLAmAMdvIQjP7HrtidtDFoVrCRuQ/OqFir2TM/McLLrTJB6/GmuwQ0lUK
X-Gm-Gg: AZFdTZdgFJHtqGoEAiL5U2XPucWNpE67bf4UgPaqX49cq5ijglCm44rJgV2PxuNj5MV
	FS/VNB4YCLGaUtNU62yYOANjMvjQL6DPgZdbyWmOUm7xpTcn3QYiZapXNz0kGRgH+X0Qck4VopU
	BjG3CYB9YgPTAlVQ+BwM3IEJFVBUQV0DRZV7pBQ5azwZ3AX4DopWWmqf4WLwNlWJYF6EqxFZi1r
	BfN+Fn5FJxEgVJxrdBF4/BrXd/Vt3wtm+xqXg/pcDD8rWEeFskEWEUudYBGHMw4My2BAw4g2RIO
	5x3VMVuXjOLpaMBvheArc4R3G83xzkjAV10EiIRBWcDl/DmeijLYVKQKWMfn4Z6TezjOmvuFyaU
	7Uy//o5zmOxs6M0PN1HvlxXhkW3J38wDIOYoiPAHhTGR8fNrGgvSzsFO7pCe3dgu/LEFF3a8=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218946785a.3.1796032150953;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218944385a.3.1796032150587;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:09 -0800 (PST)
Message-ID: <28d5703d-8e29-4864-b06c-ccb240c4cff0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:07 +0100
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
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VqkzDvQ1uWGVTofUvsGl9whuuO9sHczg
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4697 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Rb4spO3wO8GJKjlRkwMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwlzStcUkOo6+
 AfSfakbVsT4uMIUmtu4O8ycqusncz2hJumpT2kAyp0m/lGH4+SEPOztlZsnjBq5aRX74ZtffAtW
 IQd3RXN7LxIdBeDK1xGR36N5vY0Xwo8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+7TluSeg22Nz
 nY1+tN0IejbMiPV/L8lmGqMlCpa4CWg24Aa3l2MsTX04v/NHw8lZbcwcjB3WS7mFaT5qOiPATrX
 HMIhRCyXzVHU8L2AhXdwrIHaPSC9aoLpK50VD8ryk2UZnWtyblkcwksUaM61w3ERhacFkQJoCBo
 lA6vbxNcGBhXq347FEPG29J+BiQLFwLY8XV6z0t+xObU55PO7RV/FDOQNLImEBg+UimmGOoZgIc
 MuOfjPNeZlG+WUoQi0SrPysFKiXGdIAgNY1GnV0FMhjU33hCc1cZaJTAhaCFvE3bIA2PVDG8anh
 xB2dGoct5hhVHhcnq5cbdiel07IvRiUe6fgG6GrOn0xnG8/NtszoaIerGkNuxSKuJREF7al8ZMD
 NCFGrEC9v6/EuVIS4IMCftyVs3A4mMBkQa9D8U8iO8BhN5/hOd+86opkAsAqwZqcnGSNSC93/rn
 WCJ3ZudpTx+q/zqkkBw==
X-Proofpoint-GUID: VqkzDvQ1uWGVTofUvsGl9whuuO9sHczg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
