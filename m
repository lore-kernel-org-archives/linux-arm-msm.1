Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032168;
	b=P4IEgP/4cv08eLkgm7v0yRkXRMqIq0zdwZ+R+snw0CXxqSDSaqWqdpEVHctP6HtFpcl4
	 AZqlr/jYtf1m0tEA/1CrklR6BspsQTTKQoSQIw1XKp+WJvBTaQGlRbQSn9UkgYYUybkDI
	 dR7Flsj1wSjrxf2t/795Q9aSrOD04X0yB2InsZTwoazGj0+rtdgl67ucmHSklxVkhGpyN
	 kJSTyEpHwMvA7QT6xAnqmO/9AuGxgN4or02Zjhw1yHzsKqU6OdH8vlVqvmddi5BYaZpTu
	 OYg2kv7pg6PvPEUa7J71lTf9DKqlmoynOe0p/FU+tzZLiMK/f8ugcPME4niwC8yv3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
	b=czQX5Ar4c6ROu+9YbZGQfSz2qd4OEtgHpWn2J1BS3AN7wzSY1/6T4MiokAtOthAdFVBz
	 lSMhIIgJvEifNrHIqih42f4AAMLi+X31P1UaABAE2YOgLRGd0ogtYh8eClciscsTNeQ4o
	 SyZuwOaVDnvuRpxQTWowmjbY2/0Se6mPNsA7CvFFZsK2EcI5BQh5RNvMgvc8dH6v0u5pF
	 TgllNqy6lcpjCRuKGBdcGVRxBsQBOaPmocoJ1DUaV/s4j4Gjps1+j7GsowfjaWMkmhExF
	 ZlJgtToXs3C/mj4VdbYTE4J2VIMZqMUsgUPm/oA+qjyxxfEmlsk01j+oZqIcaWL1/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n0Zj/bOZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C403606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C403606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0Zj/bOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V48k3220124
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=n0Zj/bOZvkuJ/jx4
	SW6d0SV74DZeBq02EAOxxTab1jkTH+JYof+NXDQAz0HGrUcAZ3+a07F7QFSi9391
	7VIh+Hw10u01yHutCjynAqJW4gDr8nviI5BKI8KsE4KjYZY9rY4SpClkPwzt/ocu
	h9CduUp7r2d7UQraRgrbynWsG8rXADYTvRgR1UEvx94PF1VHqKs6is/901oK9Dci
	30obl2U9UcVpS7+RUc8MLxgxhGJagZWafGj1iV2sLGV7DIh+dbDzDCKKRNz9ued9
	CkOjBdEkKYVX6v0r+/Dw2dxkVvNbFBHx23KRF7cESuqGlq5MxW+VU/CUJAINmLbf
	PNuAXg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep1rd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28663791cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032166; x=1796636966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=hkSL14Z9qcvd7whHw6khIw12P1PmM9GCFdtLazCxIQEoDvvKmT9+WQ8jmrThH/CLeO
         NQq0yAadqmPDe2nekiIBCL4bLrQ2MS71pPjYkfHGMHbTKrPBHOMaO9fBUXtO6qIlDuXz
         JOM9i+kUsNwZ0wUJ78dvQX7GUwVk7BF6dIxSbf7L8D76OFDxqNck4sr1EX7FT8w0+IvN
         n+lHi5ECCUtvnOhpWcHMUJl3bWwbjfrFYfO/nmAa6tvtlMVnpz7LmQhLjyyaiKsIFpK4
         esx1Fvko08TQpotkKr/4lTHIjvgP2XsOMCpywR+OrgUxqXlGTwMhDgAiwf7mSFZiqgHO
         wRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032166; x=1796636966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=yYEnDCXpygdH48I4zsHuQfbQmj1n9ET7S/iSEPs45nPGJopdCIAeZkvO3QwCmg5LP7
         tRm45nvk8E3n2LD8hGIkJZkZvKtIUgMwyTIQu9Ruy/HKlQr4AS95KIjtwrr6hpKn2PZL
         auSWu6PeWuz5+nDOE8P6fFai0yCqsFLLznoXn4QSb5bn4mPrlU4NkIGhFfLzr2Ik3zlj
         6fL3lM5X06jJu9Hjengw5Xu8+RzBy2BUwb6jxzQ9sO3khs6RygPo3/yntDGozUVf4BJr
         Fp4cvzhfffkpYfrwNU7QYTQLTlrRP59bk7115ihX/OAcCWZ8YbP/hmThvBqF84hq0Kxl
         uliQ==
X-Forwarded-Encrypted: i=1; AL+hErEd7+EW9hgPBT4aB+qFcVFHSZH0Ol69+f88nBDLV0AUheSXbP0k3JheJdz6Mutb00LAPquI/PIryHe8C6gH@vger.kernel.org
X-Gm-Message-State: APuU4Z9byxK6khW8qesN9QmcEDlmVbT3PRFEALgHHQptbTKEVH8vT2BV
	oivQ65eoYAZq5JHpBlkeKBwQf2mN5rIIfXCF6+xWbKsUPEJdQJ0G5VSHD14h+NnvXcMUweWONqX
	NeU3F1ZR/GGnvSbCB3BLQ8ySoPW6ge92gT9FezTiRva6x3OYwPK5Wzb2aP0fYTZEzdl1P
X-Gm-Gg: AZFdTZe8qrgxtQn+9n3wZzurcPTQFlfCr2N/PUhjxEifr+V6JdyH4RxdTcwSGr1u/uM
	NFjkhhsP86OEyGXYzBaz9Sdcxs53rB34lrU+10fpxx78Jb417RDXnq7QhxN6q+Gycpl79GnkOBf
	64hTvp4r97O2qUDOj1jWLrdBAz6gSwx0aE5nYVTP1Ldc7cbwplRwWVp3kTLoIslipqKez1xTmHR
	Lr1EQ68Iiwq87ta8mVJoNTMXgiWG3lGfaJoMg/+Rk0k6EjUOjoq2PadpVqRQXHU4nm7jALGO6Xc
	uy9oK8fiqxTaF0XUnN/c6GvZ28lMk/dJlrjO0ZDAb/Rjf2gQPcB0/tvph92SMzmzuPxG5QeZW+P
	FZ6fC0tFRx6utiD5N+jyCyHKrWa5Bts2QwpBNrKKsEQamJdxxBc5wC5aEdczkdmnppbGguyg=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166731cf.3.1796032166398;
        Mon, 30 Nov 2026 01:49:26 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166351cf.3.1796032165907;
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Message-ID: <5417eda9-e125-47cb-a7e2-df00e696d80e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:23 +0100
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
Subject: Re: [PATCH RESEND v4 06/20] arm64: dts: qcom: talos: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: YR31ARIPZMYVIvP_o5-T6Ejcq6VV8sDq
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d46a7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=llHdCVt3w6ifLJCDUH0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6pNMJi50cqT1
 kliO12Y4AqbopTKrOrV52H5xhrqVUWe0hdkXyMRJcvKc+aAxVKE2ADlRae1a6DcrUNqVveLB3NW
 EoWK+4kW6pkgdJoCUGNQf1X+zeUgmj0Tii/rs5KIUFhI7vzMVkuvc7lJP/RV89cnkQq/PoqsUd6
 u4m5k+e8xgC4peIr6ViO7dqYR/rmbMXDMLNc6dRfpVA+qMeQQdJ+AUpQa1N9GTWl8xyG9ksAOsA
 i1YiTKSSvK/jf1vqKF9eN+54tvY7OiEJCQSKxg2uJipLnHy7Sflrbad4Nm4ylvcTVEjbLFRrTmh
 NfocGiTfe1/00qW8TOPda5aBCizGUckhlTc3sdWjqyAj+B004uW61txDh5cwSLFIXE1g6QDdmfZ
 6Mk/FmZC5JP9nMuecQx9vPkPsCO3HOEZ0qVfR9DREW6jAnrZ+MBAc9Od32kFTmHLk6EjJyk+cIZ
 WX6H/RvOaLzVoEkevsg==
X-Proofpoint-GUID: YR31ARIPZMYVIvP_o5-T6Ejcq6VV8sDq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX8vjhoj92iwx2
 nS4Mo+eWXXHbBDSHRqAOld3Outdocx+EOOiqWWsVY7G6501Jc6ZL1r+N2Bs7P9iE8UDabGFl7WE
 GM2/b6RauiaHo9IEkau3ghFhsMadc+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Talos platforms, the Adreno SMMU requires a bandwidth vote on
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
