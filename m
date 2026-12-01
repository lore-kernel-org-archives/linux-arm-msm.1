Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102540;
	b=aLIR2K6fndjzmTfOr/8zehAzeSZFq5G4ZOjRiv7LTzyjzjQwljAwT3jtGetVfQV4+8zS
	 FAqAtibJbsBjM6svhy7kLYjD2yWoM3tZvtlM3UKHlEOCltc1uT74oCoT+pbgSbdKhNK1M
	 OQF0frN3u0hisrSgfxo8Apslmk0rVkKcQu6ENJ3TtJRLmduBQlWH0TgthkvbRRs4jr52t
	 TKHXSmux1gLQ9OpIn4VKFBhyDP6q4DcVFZcJDn6hkiR0kbdxRs0+bS3PBTxoqcDGWc+8T
	 JOHVNPMpk3p7Nbxccw+J9yMqPIdlOQNNHhe9x0QbTZIdw2lnb5eNQGjzAzpPWB9rEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
	b=cpWeaeaexv1CcBFA7iFAGT2mUvQxJfJO+w2IIVc7FhVBjvnhyaZkO6ax9zFvzP9kGvNN
	 BjCq1dKZQYTO5vy8wmZemlcGZshpKDiiPwHWcbzPgOnf6NyVCBN3G49TLiPUNmTcW5WbO
	 IBpVmnKkCuuo7677CU9r7vvZood8OygTK2jdbmRmddnJz2k2xiXle4t1tyJY+hv2Kpz3e
	 9toFDflz2fiboCzZLa61NJEJN0dgA1fK7F+PWfKm89AegjM6OYDVswEBhPqWFNC+QsInu
	 i3WcU06RxlfwDTdPaqTjs9mzdXARdDZycbnYsmdLx35T8T01kFvi4Zda0z5WXAErUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D837606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 05:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D837606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xYQw4156646
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 05:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=; b=KfhOdd9R/0Zv+9KS
	uCfmxwLaFZmIWWg6SPr6HWSVNK6mPhwcsl04HCpOq3rB9kmBbGJLH1AxWbvvFNvW
	zvS5DLKX0JlQh5azuP0rS5DmArLgo4P4slGlbfYQTgWf/2vJ1cREgykZneDl4bxW
	BxXYCaTQfuNR0Z4cT9Vr7LIj3Jscha/J5noJzqlytv/zjytrHWZEl2/dwlBEk0eQ
	EkgwrDlGZ48cucpo3ogJPjLDdHtSi7zC0Xb67bC7q8kwdojxAn8qXywiRjBtXYGe
	M1OKb565FKoN0KpSx0umq9JJnjy7oWREdMTRA/NgcVWr0iAO+NZdZr27+0KkMXO2
	O0D9lg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts08fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:22:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso4564657a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102539; x=1796707339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=FPL5u9UCXSchvLRhgdZeAUGFFSrQQxqQF2B8XDw4Z5H0w7zeUChyUhutENZ47Gkmih
         d7Ibswry4APyS3EDZAn0zunk3UdMjVRxf64V1uC3cc/xpB46w3p4eOUP4C7B4Pra70/+
         9FpCI7dOeYO5WEm/uT4U8uk52v3FTrFoLE122O3tmTZwkbpwzwpdJb0zTGaLBl/Oqoiu
         BhlQreqcxtrtpa4GOOiwzEI8TUlb0utSl/ZYbp/TLtGFE1Hjmq3FAmG/v0I49Mb4Fnmt
         kjEQioPf6ZDCk/JFwJIyu17/r8myBTbgUwr9OuzVRAgdT73osrWQy3nz4ZmQj3g3s3l4
         jpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102539; x=1796707339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=JV8V5s6U/WW3fMgemq/sP3H6wuNjuSz+e6bqqiXcTgmIhf23RjrMB6XY7zwR+/G73l
         ompVtfMGLsUjN4jZr9to+87mxTLvtSaHb5VfOiAVKgA0IH4EOXBMqwa+Cpjy9cpmiCm5
         bkBAoFPjfnNuRaadoxy9lupplgNxAUVUQummCdjMLyapb47IXkXNM0FSU7pSljxTvY0S
         O3PoLYWLUF4/LalNAH86vy2mA9x0GVLg0vNZhuhZU3UEB7XZs3RGfYb7hDlKM5JX6GTF
         MehDJ3KKGFxU7cGl+pDXZzcSFUIJIURMaG3Wc0UDS07WBJ0vbCY5pX8ptWftRIqd6r7g
         4zBw==
X-Forwarded-Encrypted: i=1; AL+hErEEJEm7qRK3Z4eye8T74In6jG1748PAVYdXQurg2E45YS1LfeNndXXRPzDLmvjGoVE7Q7CsCNlHrYzK2t6l@vger.kernel.org
X-Gm-Message-State: APuU4Z8uYQ0ysRfzePFcb5lLP92v1AjyM5pOpUcu1Yg2nolQr5jGDRHk
	3IZ3wB/jRVCtuQQiSWzp+yZ7EOA5s/CqssuGlov3aDXFDmtZR98s81L6CT1rcguLwkaa9tUzu08
	mxOQ84eq+t1Gmfer6Q9ranJ7uZ2itb+txaHZoB+FMlaHClfmEprX7tQdZb0rv/M5wUMD9
X-Gm-Gg: AZFdTZew5Wp4m82TjGYEAOh/YEpdx3nOBad41Phu5fLULNLIovWfxW4HzZRlyy3oydV
	IdF1Fa1eKd1aoYbIp+GDLDKxn7KcIq7hjECI8Vl9ONev4ZL4MPWV79hIAFwK3Njuv8AvYLEvva0
	EyhILBkIildx8aYzuSuxENZZQBZ2c7fem6BD9CfENDJ0LVHo0fIaMFZPBEi/bI9zeiThcabZhYp
	fmFfVz3YwyJP3I/zb0JQE5hPnhFG0h4L/G1ZyqS4ommq/cvdMOv7c7jhvuxh5+ahY6iPS17XxxS
	bQZ1Q3MlPIwDKBqUtUEf0Y/wqkJQiLwk+FWNoDife61c687DFW0V4L/870XihasvCFZOR6Ni+VF
	QsEYwZHv90d6SQYDqk1GXaeOPWNvAcQDxrQul6facKMD8OoWnJZIMU0rf8QdGYZu7OqoletTx7B
	yLOwY=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922653a91.39.1796102538901;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922640a91.39.1796102538468;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm19163855a12.13.2026.11.30.21.22.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:22:17 -0800 (PST)
Message-ID: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:52:11 +0530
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
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX82qHE5sm37Ly
 usC1mGsONfx65mNLWsMveJv4GCdpOggrGOFVRGmwRe5yu7V+1KK1EcXZcYZw0jzdZUCahj9616Q
 WMJOagz+rVMM0z9V3uAUZyLbea1lMMPKCFKCkDU2/n3SufOuOaGD5aZvMK1oAoHdXfpKROCVuEQ
 kHqi2F9E0xSCRYaW8SxZKLt/Q4YlBKE2mfjWwf+eSQp8uNw0SNRu8cDVyMZj+F2MupShksrcGv1
 Avt/n2JvRJqy8QhzL8/8x4RDu9unrwZJ16qrOF6lxPxLpp5UgekXfA5qZWqiK4MujrvbJd9NGNg
 3JUdiyiBg0YjyrBkleqrQBDACGgQW1mwEWzTjk/H1/h2akUhmgw8LzWhpEyd0nOCF4Hzgx0rgW4
 +PVKU52ISUk+u3a2AZeNjuXEijgthBt4Ia1+xKIWBZATr3VeCc0oCI3M8GZ3ViDfUKoDbtTKv2S
 x/vQe70PcFkqO+kKg1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXx9AdXbIIfeB7
 xZ2UAEJbYwnBX3mzCJK8Fx4pkjqxZf9stNCrT4zMYuCxmdAQAqXP/14eBw8RpSRJ89S4616LCXZ
 AoSP27u8RQflYQXD80gUYjMcA0pdsf8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e598b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=w4HqlOmthcTj4KtnZRgA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ML2ZCzUpwIo_khwuPp0zNrNBAHRQb-Lg
X-Proofpoint-GUID: ML2ZCzUpwIo_khwuPp0zNrNBAHRQb-Lg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021

On 20-11-2026 16:59, Kuldeep Singh wrote:
> Herbert/Bjorn,
> This patch series fixes QCE on Shikra and targetted for v7.4.
> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
> backward compatibility.
> This series updates shikra fallback compatible and hence, both patches
> should go from same tree to pass make dtbs_check otherwise patches from
> individual tree will break dtbs_check checker. If dtbs_checker is not
> blocker, then patches can go from individual tree.
> 
> Bjorn, will you be able to pick both?

Hi Bjorn,

Can you please help in picking dt-binding and DT change through your
tree as there's dependency and both are R-b too.
Picking just binding change is making dtbs checker fail[1].

[1]
https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/

-- 
Regards
Kuldeep

