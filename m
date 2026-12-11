Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=NL6N2qFUc7mI49dHaMRKW6y1P579avXg4AVqiK4zPrCirlpcJpiIuHZ9LasSU58h5bjC
	 aD6luz7jcJOHvVpPGVPZuWDH1A+WRUPk+okSAlm5vIpVPM0J4VrEzfW2HSIfV2+Jm3LSX
	 e+2YN+BMk0+PJ7Xc0kx77BYcFtKjxceexjqxnwB/hIWrW4dRm//i1cqRQVW10Iu1yl0hQ
	 XmIC647d1ESBTnkZHBocjnFGlINDKeLBvsKKpbhO9EpH3DWO4hMNF1bgzFBmtLl+8RoQE
	 FxdIY5bW0PzGJAL4wxpcdsV1kbT4ThApwBUEZiOuuT3Sm9n0TKZyRCTzsfT4naekGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
	b=hKMbXlw8nNX23vtF2VELtJofphPP7a6XlcGJvt7ydJSvtYbQgrc/uSAb8HhofRjVIk4R
	 DPxR8W5MT7PizuYX61OrfgCYcN65OnZQBKj3uP5OUieICMjLntXuzlubqeesky+anEFce
	 jKhCCBGGj1sbOqwvGBVXvs06+1lGek2tTbY7XYy2dqb/sRqkSQVAgCjW3Syw+S99MVJx8
	 aKQpDuVEQ8MKk6D8CWyS1k0FM2qbc5ERAIQ/2NkB6ofd/RFhT/oSaKwF/Gq1SBdq+9sqV
	 FSP/D8dU5A60QHqEZG1WVFWLiSfcOA5ygu4r/Y98GmSqrLn3Kd/UZUPiCrOeMTVTnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEED5606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEED5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pq9a904772
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=; b=Vl9N3jwNgVWn+Tup
	eK9Vh+fB+X696Y4pFeA5oEdgXTH+pZI6WpKOlJUs3Nzr+wlrggH+/W3PeOFOYP60
	VMv6WRfEVD707ZKRDfrusPzr7+DgQUJmKk8U2ts9ohRw9XglmdKaU2DDaHM3rOAq
	NuEBtAVxiY4XfKUv8UBIhxpFmHsefb7wct+Zwdw/vIgQrRZtI5o3S0/6j1Okb83L
	uzfnS0tF2Gw+lFl8IthGZEdFu9DvOK6IYjw8at1eSn70Q0sYlrvebrKDzKqFkvln
	RQA9n3D+Ne4HrCwsErG6XpdmV97vcf+Ts2J1pedcA1DpiLjq1WM8WBDkuDrbgx1A
	jBS41A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa44p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so2675271cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986776; x=1797591576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=TSiC977tji/S1tlrBrmTwtB1wqNuKy3RQ6inwVMaXPMWAcEZYmH/keQ0XPEZSnABsK
         EgFgVOoj4nYq+2/htZMCKn+DoYI/M6q8eWo6oXttgA3RFf5+aQLgHqtXIV+ok8p5b+nm
         ChVyWig9K+gs51uBENF5BSey7Pd0jvcEEbzLTgtkGwIUqlIGjJx6+gAPMzucY9+8p+bB
         VEsgPP0TJ8HCnNVO5lYUfFzEmyflU2ZykGf9XzbQytz2fHJuPCq8S0mBgqv1MKKBriQh
         w7+B8Zn52zxveHSKqmWs2fCEjMk02Mfo6cleDXZLVtPWlv26MW30gH+fb1eJE28tiqO9
         RxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986776; x=1797591576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=tUA1+pBRBFlj9F0d9jyctVO3sxfaGbE+pH7IH+PRUZDBHu+ooP8JEFSuMzTHx+Cul3
         nEzsoolaFrfUX/0Asx8htcOkSmxH+owAViMZncMngUQrmflcn32X+2TIAmPnmbxYg5TK
         HR6J0iIX0nBOqOkTY4J+JYkYUAprjfLkLn3b/x+zmDSHQKoyKWUvd/vsr+UCJAvcnbHt
         RH8cfeajwOSGvc5KmriJZ4tB1WqjSSwXVb8T5Axol1gGKzrqsC1vE5tHBQLDbSO9Vs6U
         stWqEwP7jXWD+hQ5nEedIiJgyB7DQkDnkjxJiO8JZVriAtqfLi7QjfYO3v5aKdo5dKpJ
         2Jsw==
X-Gm-Message-State: APuU4Z/ARvd80mqosADV+4cuNabUtSY9m4abkeYO3myLCF4+liVrpMel
	SNEbvzvuNk6VgJeIVlJHwtargmBqfn2sJh+P4CoXORkOSE/avdvk7PQHe401ZgC4fUxOGQCLTKQ
	Vj14gBwBMpHkuuQozWvPQsHffrA3vE5uY4GdKwkCqorY0g5VA4pJvj25L82vMl7HtxRmS
X-Gm-Gg: AZFdTZdHIRTOdlV0UYGsRfD7xE4zLuix7by4vNkhTyHKXYRQRG/pNvwF60iwRXjMcJg
	YMxm3jbeCqdzAzbFDFFteEt071xp4j7hS/cgAHpCvYqwPgk7c9prjYX016wTFJcLPVIGaM2Iu7Q
	l1ix9omdkv/EIRwivdMpLGiblMGy0FIUC6gVo3xf8tFB2Tdz+imwVLwx7NL+c+exq7VWwPnqwik
	k87+DU/ymQm5xMEA6URkLm7Wtp+F1CgQDkQmqI7gfC2aUzxiwP8voQBgnsds2mx+HkkAglGhUMQ
	Gq+/QETca4cLyo3zANxC5kDTpexfkSaVBbIdzBlPv5OeEH7itkL0vkQr/RPubCcxOMkI6YsXihf
	VfIBqBLwMxJTrCQK7ZxKC24ow1hX8tWfUn0UCkloot4GD1JxLSzlG6ndcNZrtx12qjMcVak0=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673341cf.1.1796986775873;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673061cf.1.1796986775288;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm70343166b.26.2026.12.11.02.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
Message-ID: <d4f22ef9-5f52-4ecc-a20a-38408895cc59@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:32 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010
 LDO6 from BOB1
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0GFuLdpaSWct
 XVpQ1fgPYxQxHy8OkIkBUQAqzexxlvRYIyzTN3Zd2RgdjeIuyXGf5KYcqX8BJEuUySHAky5faLs
 mOtP44eyNeECi3aPPlfoweZeLbsbhE0=
X-Proofpoint-GUID: suE3Ty1yAL9R2jydNPU4kEZYNMbEDalu
X-Proofpoint-ORIG-GUID: suE3Ty1yAL9R2jydNPU4kEZYNMbEDalu
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd798 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YRXPKOlQMCt6I_PfEFYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5ppVOMCrBJT5
 atd3If5bI5h2k3DUMEe0JfBOLlbv5tJUovBGh44LClWcDpJbelo55jvece9301HjCvnpZtNW4LE
 KVgJd/McytZi57nRFxNd69IdC0MRgixrDbdGXYHd+y3D5fFCybnl9adDbAqQAY8WdFbiqoTsl7M
 LPjvpP7/XCymzgnr8HGxj5lMQHyHHQhDeqxkUUs/pbZ64qk26sVH7xp4m11KuL/XNOXE/JB+20h
 bSvxDJ0zFizJqokmP195UBGRMbRyGRyJKLIX57OdW63jkPLFDOi2lYJUiby6ISECO5DwYuJI0rD
 9dtpfbIi+kPx+WoXezVz2XifZDCY7fpj2SQU3KvEQmRaWcakc12aPEuiTldhW6aNHH0sGATHei8
 b+GjK0XgHf0hA1/Z0Qr2DiAC3grqgTaPID9z+vFkehe39cIvDglIWAVf6m1jwiqltbw9diYTN08
 Oe8s26mPu/bcTcPQQjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
> its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
> it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
> from BOB1 (and of one at 1.8 V from S6G). Do the same.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
