Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420638;
	b=A0WIfh+Bv07rpnY0DEYw7mNPVWvrEGJbI3sWu+F3XuIRksrgyE5YIz4IOrB6X7bbd+Mx
	 i2X84eul26mO9Lq7tFXMK0VdO4+WefrU69s0JG0AO1Wcfe9dyrlbNQ1gWgwKHfGSJTqkB
	 ljMnG30PSUJdjOjcYyAaRlZHU2V7MqIkdrVdB/vJdcY0igzJZLRVxT9Vs36S+KTg0cU4M
	 k6I2FSQkKnCsC73iy6zoaszs0J/TIl1770cT/fTo4uR3knZGS7K0bkRtyK+YaFCTgndjY
	 v0onMKwiJOOBC4ugnVbv+KjALcsdP0hg5baprhMTKx7mbUhdY6fHf54/f8gm3GeZMLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
	b=c6rhasfjPW4xUMNEVG5IBRKU96pOHkk/bCVejEkX4TZnfUcU325AgMXQad4JmHALysqd
	 ACZehkK4zTHHqUkPGsZ6nyQbKVlDL83bezp0mXfmP5yIa4o0Wsjxq6ILnpCmlE2EKWrUk
	 kUjdgu0KiXhsSXOys32Yb6XcrXSuWn29XKCFz07vB5NsWSZp7hDhQXCqo2YR6L8DfCKI4
	 VFMMvtVWOlkOwrngkFiwCxK6+7UCtSxdIZAFa8wGlUQ4t6+TKvo7jvmrEnFb8v2/6bWDT
	 ixw32sMcDoc5lQNIgfzQ2IMTXwPD7CAxtGoEp1NS4Hqp6Tdp04UXKi4c1cnq+X1Vcbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cN8dFq7p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89C1606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cN8dFq7p
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XFbr2646077
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:30:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gmne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:30:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so33553471cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420636; x=1798025436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=cN8dFq7pb3tcPeDqpRBSzojRjj23ilTW8mUxztkkHdFn4DfzsgESIQIVA1feP65dkM
         l4Segz6tLtepT5MfiJThoLSm8iyEXfhXXyv9pWIlnVa06NXtFCn+1qFV44nHaK20/0/z
         NG/aoE2auU0QWzY3jZActszd+hLf0fUbVz9xn+P/Gk1jI/Sgbve30gHZW9NtqnG5W8wz
         WOAZ62zUI1lyNlY9OxZYTvUsKk/BF8UDyLX8vOD6JhvZbumCFfMuvk1aqjWchQFZvFdN
         IIsscEwz/FJZ0GIaGTfcBKxd+z5iUQSH7+O2Abt+tPQdXeyoKH6Yad/A//5XR9je0ZJw
         065A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420636; x=1798025436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=AoB64dD69ka384SVgyhirOeL7jzb5kjyAwKhTNodI3ezNVqcFN3768aLk6uES596WS
         ZCDNszYHHvoouFiM0OWsfKmTYtXl92aerxaoYeLiB7pPXuDsDsday/gECS603c1CH3vQ
         m1fhVxpN6SnJn+Ud3MchI3pu5TuCl/mKvj805/jBjpreDjHHjPjFumUWQKvd5VZi3KQ/
         u1vy7JKbCQv/sKSnb1TANL2cFNGRC7e7XC1SfCJL2ajOY5RCL2wa1phmEu89cq1QHzpk
         44u7sPrN2+uHCy4UOkL1AcbKZng4mU/rUoEShbCYES22dGtqAZn0pFZT10wiKCiJUIDi
         03pQ==
X-Forwarded-Encrypted: i=1; AL+hErFZv9fhde7DV5areafDph3IkXMANmY7nMjOiEdY6KdsYnGVgvKxgjvTJOuDUaY5aorxHSuLY78oSWxl7VOi@vger.kernel.org
X-Gm-Message-State: AB4q+uEy9W8zUZO5syA3yf6oZ9UO71b6GeUenZgctd864u1oCRhzmwDa
	EgQzGnzr43TwFaqE+awNifHAUDTM9iEXAaJUm7yZ1Q+bnY/1OEJjzM23CYQR8U5Ne4zhPYsiiIc
	H2AGyVPOWipFCmJ12x/qrKQ5FvmLg0ysVh/Nn9h5arNgCfCq35EBNMpW1iPX4ilG+0BjO
X-Gm-Gg: AZFdTZdayMm+24l4esx79wWRkCi909OsQ7BeM2KY9W4PjPddzWvDGUBy2ZdOEVqLoCc
	kNihTAZh66RZxGbTXYUVTJDRmdWsSKsCvzMtZwcEhqY4+2rX74Z/II2Kst6l5BlyQnIzROO/qKF
	ToyFIrcEihV2GCiVRBzGuUM6xdjA/psAvrjyeiCg5JO28peUoqxRx2C0ZKZVnjC1LWcZSVBafZm
	CeYL864gDx10qfbmVbV4ow2Pabe8KteRL8qcPKC2YzPUgmri/lAuy2xP7UJXjicFNma0l5wCUmN
	35SLW88N9p007Nm/VlwiTvcLCF5QdRfCXBZ0Le3+qZ2kjN5J33C2dhPbrpP8dffQSselbIfTHh6
	o1llhh000TDu09Adk5svRUeuCeAqUBYRfhUMJBp+aRajZhUrMw/SzIwWgQFylAUlY5kK/K4EI59
	M=
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27300511cf.7.1797420635686;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22765c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 2UaTlqkWt78ykAjZb4dAbaUrPR8XY95z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX3ZF7ImGJLfNo
 SDBRYjkbPtfb/OXq+6+NVOjOZnOhUpY5JpRjuRY7ouGd+Mp+VTG2OsJaa26+JddRNZ29mweR36D
 8A7Zr+AiHYEab/eMG6B0AanbjeF7Pi0=
X-Proofpoint-ORIG-GUID: 2UaTlqkWt78ykAjZb4dAbaUrPR8XY95z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX6so0abWvpGko
 9IEM0IOgaaFyLKl5VhsoxLElKYOYBmB/JFdbPfV3b6lpVTeFBE8Fs4ekpzEh9pzNPwUm4FqGjro
 MpzVWEbFsnIu2Ct+Nk3K4FvIZ3VXW3YtN8CU9/KcsFJcGBXKJABRrFoEhyZvkVswIpSgm3icsg5
 CYUg/OhASRvZ/lcsvzdzAaAaAGng44gRpHutBEQzpZDhHM61Y4IO5PIXNILy+J08L8Ez7ZSO/Ye
 +/r1FwZGA+EZy2zH5yNNHnRQQgoaJi/vjCaBIvx7Qtk0BiEErFrqKptq10h9ChClvMsWNw398OF
 1lJtqv60g0W4dRUu/FRyATjn3+kMkKO6bU81Dcxd+bMg8ngtfLpJhUFBoo0p3yRTjVrLvaB/cr7
 iMRRrK1QWu4oIl7eQA4faa+uf+4NoxPwavNsSbT5XbWQ164BkrSGYtecbtvt/DoDfGslY6N+CtG
 Fh+pibeg9xKKWtgwqrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
