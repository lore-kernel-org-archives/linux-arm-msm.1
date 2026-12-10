Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916285;
	b=YEuwvOPyKWYG9LIOH+DO6r+QFS9iz2Q2aXIsfGaTPWsCcTBFqC0KndmuQWWD78+NllEL
	 wPdQA65vmeCtVmvYt9ZlK3Q1ub/c/gg84zi8PoQBS1JlwW/ucl5gwGivhKpOB3p1UdM1R
	 d9MIbF1PCJQBWJ7bYAGRpV71UpfeV8j1ot8WwCI8ghsZjZBJJIEKwEkFk6yWx+RcQadMD
	 hj48OQtyFTg3lzuQAMP3sZ1Aggk/UECTcemEoB3SweMeXTedmXt+9BqgWA5B+QJAOUhH1
	 l+KC4JXRjkZGafphe0e9hfbGRBs7oHwn+8mpAnmI9HD+pzi/PwBZ/ibs0lnhVR80GNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
	b=bFDp5BgBWr/dk0QkOpDIk7J1ecljbHfutauRyNa4xiL9j9CPsLw2bvoTqXeuk3a7tJJT
	 Qmo1gRwhHtqrKtOcsDE6HSsMuNpciFDD4wpznwsisHFalkEoMhjo7ffx3ClrWVATftDBc
	 Zw3NN/ClYIh4bLwnHwHkflHDKW8TaZBiZZFM23OYf+jnDprR+1y3AeMrs3i6uQFiahfD1
	 1GXSOsxqutavYZ+MBe1F0Pj4Ifwi5twUK4nPK/P0AURucDN73E0bJG1qtz6Mgiqgzcb9r
	 tG3cv8OTH/HFgQVEibjMFyJVi+zd/eS18/5yzPv9JXNDXx7V9ytD5A2PEWDXUtGii4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF359606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF359606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJSGs2667906
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=; b=lFRDFxw55UMBJd82
	c2/lj/+j+3NpSYLjdYllrnbHyICSiWW7AxgtNuldN4Eqx7u0plGiyqP78yPMx0IH
	9nz5Vu3xbR6dOtjUY2pZGH3GaZp//gCxTxM31dkV7hzpayihCxdRkmWD0wEnyHm5
	RA7yU9GFfPheeSw6NNAy5aSsf6haFwV+wZke8qNc2v4rM/UB5mX4iMiIhRcTbNo2
	lXOci/h+/StHrlpg4y5pnTWoMXX50VssKKrTjHxScuzCxk2xvOOy2fJwMjWc1rhl
	OTD3KzcbSus+eDDDd0AXPPOQwqB2CGAtg9RDDkIGaIt6dJLnIMxLq3LYiWYy/Fx2
	EtbJGw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s15a2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so3446131cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916283; x=1797521083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=URgEkE32G2qzJUHNChSvGt8t6DJdeiWxG+O/ggSW/mNRFie4GJ5cPkA/gmW/i5e5/U
         mzLFz+ACwTfc8LsWNo2+PzgGQVT+WSB6fVMXySlZ7WHkyFwxywjVK4rg2/wNJ9y7P1EX
         uiFaY2lNsNbem37XXidzRlrF+LnRrLuNvLzyrk3T9eJSWfi+5CeFEDq2KZBuVsT98KWT
         FPefYIneC2mTpYrhNDCZPZj0pZF3jXLsRfiax0W83g4H0VmuxB18l/0QgJGk2sY4wY1Z
         PBvAQSisZArNSp8Y7X8fphQpcvi2B8DkKRn+44YsbelJCyeps5q4x3hHpoOs0oaRw8+3
         EaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916283; x=1797521083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=U0x90EAso+kTXuowcmTe+iSGYY1kriTZ/hJFXkOPqJPkVolekBPimu2RTzZIjcSQII
         MKL5gbcQL6YSsqXcQVokWKQOizfJQDu83KoQJx7PLbwsyIU7cr85aA3AqMjziJFMQutC
         VqqfdC/M6kSyiKEpki9jSy0MQ3AjPT22iAUDU75SaPw8MHiisXatXige8CwJWJ49f1f5
         uZQYjiJMG9AnujrvMTJacFLZ4UqJrwB/8PEJjrW7IGePyJr3CStFnbEODYNIYtEEX74l
         uyRAPGjRi6FqmL48FfSKEADpUnwJtxJWrvdGh+v/xpS/23Et3eTB7F9HCSQQn0TkUsXu
         egnA==
X-Gm-Message-State: APuU4Z8pYrqvE690JyhLzRz02YZUOrTRe2tGzpYpANbI1mhVX0AJZp8w
	tBspuHg67gyCcFUeVikEWgeqvYtdLIKUTr5uTKRk5Acu/tmX6NsQRRU8YOlCvf9/IWIBAynbUyB
	6xHWb25TpYZ58w1MkUrx5i+v57PY3rbTXJ7KAx6O+Z21+/fuE4OU7fe+PjPDraCDKyaJY
X-Gm-Gg: AZFdTZfNz4aUayMZJa+MQ5w8MsQCFp+s6bTRvZBJF3Ojr+mPrlTPiZ2BxQ73lPwf/bW
	ccJ1u78vCezutnJKoACRUIxmW4l24ySKriFi/ItxZYeVf4wQRdGVCg1AT7h2v9ePZsLLHPcecc6
	gq3SmaC3N8VOHC3LW3rUpE+fpnHW1OS482D2oHbIILVakE5EEvqgRHBOlvra6zQRbC8Q/oTxz0d
	t1J6gdAWtLVzQmmGhB1I38eUVw60Ps/d2iI/Vl8X4oBcJu7Mhp1XfuzanZZb6vXRyMAXEG/88nA
	SLP8maYMlXQ0g6G24wDC3qpLjsv4Kxa8M+y0/XUwk7vlTwesX1j5r47NyFATLGs0UIF4w/8j/Y6
	1X/KGLWS7//VtJAnrZITN0MBsFMYKZufrmoORBEBvf3pcbsmEiYfa+w1iz2mPDehguYcT/WY=
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362721cf.5.1796916282856;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362461cf.5.1796916282380;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984cbfsm204983766b.1.2026.12.10.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <18909118-1843-445c-946b-b510e94320eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader
 explicitly
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwfyQkc9gqgWE
 kayxbqP6oe4DoIRrdTsy48vh9RiI1qZWwj6E3u62RKsml+ZCaBDEmMdut6g1JEbOlVYjgx5UVbB
 RmS9SvzX3UA9Lm2W6cesQSpFYqc46UKEPjmpkfnGV/e0PSRBbZdIdhxX4Y+95PuQGchI73c9Na1
 UgP+mlIMuxjrHqi4yZyjenrN6fc/NW+pyRcNnwaOFJDzU9rjNrFjBkT4ZMb00CU+3Ta8b3LT1iV
 iI3MhilQB/EH79gcF5DPKYfT+vfwd1rj1gSLH1pk3++YlrDlGeQFX3AucYZxFhx7SUq+/8ggEhn
 M76TUSvbDmzH4CygSNaMYECU5oHd5RFqp7xtLLqgGlR1QfSVKJv5qgCKWnx4KqeY8y2DkQLbbOS
 3tYxB0dZX2A4jOMurZK00Di5Y7dgxefoggZw6zdAHHOMTgTiwTkuLoAeTPZupE8Zg1v6SmBJcqt
 UtFCyDHZldtJjCR0mqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2HPBQqlqo0f5
 gqU2HuKDlKOn6F4EkrObvCVrb32u8V6lKEUitEKR0v6fLTRnIacEpFSk5OZ3YDNArlosReMRsAi
 yZVDXQACKpMfmVaBiAPs3p+YQHU0Gak=
X-Proofpoint-ORIG-GUID: rpBWGxMBZJnKIZVkWGqEh01etIDMpvQ3
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ac43b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SYtM5f66DbuRs4mlsX4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: rpBWGxMBZJnKIZVkWGqEh01etIDMpvQ3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Set GSI loading method explicitly in SC7180 as per the modern binding
> and set the memory region for IPA. Unset the memory region in SKUs where
> IPA is not used.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
