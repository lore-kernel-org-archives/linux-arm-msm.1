Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249984;
	b=tS2Mzh00QMquqB7WFB1/iDMgScq57XPavoLmbMr0mBGr93ceVCImM+L0h32CZK+gdWR/
	 6tu2pbWZ0h6Jrq/56xVUkLZVgctzBY/xLhgvXMTLZ2zSfCBTZNcBEtJKdINJsh10SmtQm
	 0It++vY1QRXB7vI0HnVf9JBVtR6NlOqu5KBAUNnI86NDIxBpFXXUrhR5oQKHSd4uOPJka
	 xKg4MsyGQgNWQ2IzMesMge81CBWHR0Xh3OAK3lp7ajQ8PIC7ddnHnshMP7JZYKx8IrlJQ
	 awfg023TTWqCECauqILZQZ5t58qkuXls3e2cxxvfWNsqULLTxn2i2YrS+KKOO0P6maA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
	b=3W1cPutFJjyV1ili5XuhaAL/wDcta158imqfJJwJ0FFGnl5mk9jMFBcUII7CsscKlyLp
	 tqLX8uH0xBcPro5+rRHlHqQX/erUuZeww0+ZN49xuSp2tmxZVwfR5YYMst+slNVb3lUuu
	 GwvonDpPqV5VG/BQNUheolnX0YFcdn71rWy6yVLybLerGsIO9Y7U+U/1neTL8V/l5W8dB
	 g+czoJU1B5noVbDauF+N+tLb6OlkaGFVvM0wCzTMGINXm8g+/kk28CSxdfmx44aL0+3PQ
	 sTKuUM9r/Kx7T30c2pXsgzU9vHrNpZABp19esaajbH/eCYY2GnUBJhoezNUuhbR2krg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koMIGBfn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3P8taTP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9178F606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9178F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koMIGBfn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3P8taTP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYuS1966695
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:06:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=; b=koMIGBfnKzg/M/Hg
	uz5odkMeik1d6KVlqmjhzHIXZhvn+FLx5vmj7jp7r1+gb6/7xnmXzz0ZjEn/iKer
	rd7qIzeb0qJ9FXFfmSlRHy/A2JQwzVJ/6Ez7KxfmWa0fLW7ZvusRMtXCfhfepX+f
	DiKaXoNFMcjISq/2lKOu3omfzGqpvy1LD7EyLSNn0tHGnznYaYu3FcMwTbFpz7fD
	FLKEak2qSfnig4dSoKJaePqSSAtDUKJ9xCVbT5KrUMCj2ox45HTJoy/h17TfagMj
	qIOK6oxxsqPBKr/u29/+j/lzcuEZJYIgX+4evrwdr3X0e2IOciO0hX7089Kilktf
	gsRgNg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8kyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:06:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so2748261cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249982; x=1797854782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
        b=b3P8taTPCpBFV5IRPO1SRNB/3G/+38c5dZJW5r5uZyko87+wmKkF1v+CR72Ec9gLBw
         1ks/d4+dY/wxcL6mcB5ZimZIEKwM00w8Mq0+aSHJskfeGy1rQfi0J6xtBMUEaoVfopXg
         NXrK7EeMJOSIA0oimaw3P5SIfulmF+MD9yrTOvzNeYa3F2U5Rqcvte1jIDbKgewnw1T+
         /UTEyxrH0R9oxOpnnMwrmKu4Kf8IyGPs1AS0R1GOWDx5LoDlXNTJxfskbwGiLrGfyG8s
         bCCYfmmybUr4q3ts0Ef9V6RTV7RK6h2SPxVsleGMNFCRMXJ8Em2Tm7LMWbak2xmQ7Hdo
         jQew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249982; x=1797854782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nHQdmf2WiKIqfz5zrsCUsk4tZymSawmBfYDmwTBnj3M=;
        b=ZN1foWggBh54Td23l8oHAzsTZSTPv7RWGADYYmiqFTYc8WfttD0uioFC9zR7oVd3ps
         m5xGQ4WAxIU9pfi/CupsJWdByXoLuThNRS2V7ZuX3i9EY1bfKCrtNLe30j6HPH/HA8kA
         OU8ciRo2XUg9Mzcd1DFU4mfD2ocRChbQ3ohZs7hBZhThmSBY7jo86GyrtivadonFGPUO
         5wAx6EIvt7my+oo9tR2Of0hE+LkfujTKS5VL0xE+DnxtL/dtm0ubW/xIFD37Jc/RJJeU
         CUs7EoFh5KYBv0CxaC1WL2lZeN3JKYSRQWTmR8W2YQ6s4JMj0VTcW9R7dsRjxw+10men
         rtQQ==
X-Forwarded-Encrypted: i=1; AL+hErFXtBN7SQbXKF65OMBRS+r2RjZA+q+bGnd5pZk78M7r85yWgoAtPrzwdDqj/kvyc4eRBGHmfX4tnLMw/Oov@vger.kernel.org
X-Gm-Message-State: APuU4Z+HB0QcJh0HUFRN/fl8jLScEoBrzJ5A5DjITLIZ07VXk4YBj+yt
	2aZLyJfgDycXR6GmtbVVlHoNx/qJlwd+zCVYtlXORZ7dJVJc+dObGSiGRpM0bqNc2RWpunhJVJV
	cNW4qMG09+Uu9Hj8ca1b7vmhzzMjBm7/5Q2W6kEef+3JfYsYYY5VxwZwItk6VO65tG/8q
X-Gm-Gg: AZFdTZd4yD9hOcEpGkUBYVrT07wC/C1D4sgImW0DopJwPY14kAeNb1u7JhtGKRLJ+R0
	0t9PP4fRGbjPtbVxrrSOWp47ZLHahHWYoCTLUVPxtQkDj0gGBT8CPaKY4qBWqL5Qdz21HC2bUId
	CkfnuE+ot/6hAKU7Lt7rtuQFhEvhucViULtSINSGdpa+BF1dcJFZeP3l2/53gO6zLlXelJeJXA7
	4A987bbhAd9FiZFE9LhxYcREybwcus3QiPnyj/ObgXuxIXnZzQWN0Si2JmlPYCJ8PK3u9Zbdkx/
	LSe52w3+PHF1wAl+WRgP1QRMwkQK68wkJBiSHEvdL73ix3aLvnKj08PViWAysWXAHw2e6Zd5mg2
	bPKr8Vvz5m1BiJI0ZNfB8ScN1iq+TnsiHXgx6LWSr48gwQBCL9EkEXL+K4su6i6qzOpo4WQo=
X-Received: by 2002:a05:622b:d7:20b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55ea6b4b258mr128096311cf.3.1797249981822;
        Mon, 14 Dec 2026 04:06:21 -0800 (PST)
X-Received: by 2002:a05:622b:d7:20b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55ea6b4b258mr128095681cf.3.1797249981135;
        Mon, 14 Dec 2026 04:06:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm168132166b.45.2026.12.14.04.06.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:06:19 -0800 (PST)
Message-ID: <2d5294f3-dbfc-4f0c-9219-92731f13b098@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:06:17 +0100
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
Subject: Re: [PATCH 2/2] soc: qcom: mdt_loader: Validate metadata sizes
 against the firmware
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
 <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXziiKt7Q/tcDB
 FzWLfs3l1BAQxx+5/Aj2sIkcyNh834JOOIEwrKG1J7SEBzQpE/kGxM3jihPv9NYJP1mb5BUHj3p
 XQo8fgOalLXC4NVT3cjb1SxNKpWBE9JYCJZw8fRT8C/N4VuH7rqcls9DuCURq+WEIT/FDWLIcvk
 XXS/a5uKrZoXgyAVeAAemPf+vmYwRMaJWWJCvjQoT48UjhColcD7JxP3BnWXmJfvF/L2Ip3IvRW
 9bAXHTz3rOjuqzcJQLZOlidbXpYELAtSade8YSNYgDWrri2zOEzsdEVjthHTZh9vBKC+jka/kgZ
 +xX4twXTm2ANC3FEcmICHhRPYKqxW/x+izeVoYsVygfbH3WdI4yzgowRIB6ykeSTWO7hzATMjbZ
 WIyKiKh+iVuVfiJXGK/jKdFj/4YL+WIL3yjlpESE0kMdndHHJC/xu5HrSdTanSYeq8hWcZx2MZn
 n/8j3ciGs1fVIoFyGkw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fdbbe cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=wJl3UhqZcG__NhVC61EA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: aOD3bvVtjnEfQYnzOjEO4LV3a6nEDovZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX/Sm6yWzoYY6f
 OxL2Kdjtg4YGiD+fYKPSQv5jUneFedElLDg5eAm/YEkXt0GYLITCnpPRu7lINXpkiTdo+cfcAQ4
 Yu/YyAruvcurcZgD74IYZ5jzyTtRh24=
X-Proofpoint-GUID: aOD3bvVtjnEfQYnzOjEO4LV3a6nEDovZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140048

On 12/5/26 11:26 PM, Abel Vesa wrote:
> qcom_mdt_read_metadata() copies the ELF header out of the loaded
> firmware, using the p_filesz of the first program header as its size,
> without checking that the firmware is actually that large. A bogus
> p_filesz thus makes the memcpy() read beyond the end of the firmware
> buffer.
> 
> On 32-bit platforms the size of the metadata buffer, ehdr_size +
> hash_size, can also wrap around, resulting in a buffer too small for
> the data copied into it. The same goes for the p_offset + hash_size
> check deciding whether the hash segment is part of the loaded file,
> which can let the memcpy() of the hash segment read out of bounds.
> 
> Reject ELF headers that are larger than the firmware, use size_add()
> when sizing the metadata buffer and check the hash segment bounds in
> 64 bits.
> 
> Fixes: 498b98e93900 ("soc: qcom: mdt_loader: Support loading non-split images")
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
