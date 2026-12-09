Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833101;
	b=GH10R2JwmgbYYZMxVaLkD5qz5cU3B5W3TaXruGQbA6BXn6yanrb/R+CPzqlsrxDnkeJN
	 nXLE2OnBBvBH2uEEtPmIMMn1XxIIVXfMNLjXsZktjDOxo5xFaj9ubhjgn8hyTydPkPzjn
	 VkrY0aXmM7j7x4LCGk1L4COLBuKVRLvkUcHBr4mUqXrAUp6Q8q2PFiQCAeQmAuDPuUwVT
	 noMXcrINzugxqR97lLWrobLpZuspU+1esuUssyweKBZPLg0gbw0DVjt0uDKAx53Y67T4C
	 DPGjdVZ+1Mk5B2DtHDdDkbKPuaCTRJgq3Ojypimb7UblxE1xUcNqFABAueF5Y9sU6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=;
	b=3wPOVkxnyDw0ZetUZ/Pg0E2e1DBK9v+NrHkIyq+BXaHBsr6RiW8+YwGDjd+TmunTzCVn
	 fwtlqL6G7aBIKHatcBPYpzPyWpbMbfWg5mc/B5uCOLAsDhi/VKBEsK64VJ3lsI+13+Raa
	 Om5uGWI1uo4qdDfjuDDiIHMWOVIjpiaoQMShaYQsyxFKApVAGd5DhCY9cd2XGLHXxwc1R
	 fMr+jgEdDu0oEbl9kgwF8vklKx9Y0TW7hr/zw5PHUblnWnbDI22y3Qt8ZmDRpsW6/KVEu
	 DzWIpC0lVkLl9KVrKlD9c5d+eIFMIFEkl0USUFVaqYqHkmNicxUMQ7HbId3ZaeBuT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpUwGRHe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jhHwtakb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82491606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82491606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpUwGRHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jhHwtakb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FkZma3665745
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=; b=TpUwGRHe0sErOCC5
	s661KjaQH3O8k4rJNajAXGAysEAomrdaWaT4XUl2yHA5wUdKjLROh4VXeBQGOf/+
	Axw4Id009z0Dilf27guR71D1p5GY7308dnypEw5XEjVF6Kjwbeael5j8kL5Zv3Fk
	dnJS5WN9T3ShErUJVqKDB9oa+iffgct6jU0qtDjSJg2I+IFzLVN31EQPLWTfeQ7O
	xyOtTdeR7EnWQcUq2Ou3sKcgYE2uoNCGdYH7f1LIriMPyNwYHB7GG43InR5UAVEx
	Ma/licEb0I2/aZDaluDPLv62LFJXt/SgUKfc54AXs9/qe5JmaePPYIWnulP1JAU6
	5RssxA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abp3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:18:19 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so19497e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833099; x=1797437899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=;
        b=jhHwtakbRrzvSi65I6a02v6WlRPofiquhU5vPh6wKjKaDToSt+w61aWtYKOisMivto
         oM6qNnjYmqodDAHVgrMLtyRSfvJjNGxkG1usMB/9Y4/3M+WQYIBzCb+KOHjjRvUqfmmo
         fSqnXU3vJq+wiztn0zKPOdZD7P01DLbkDxAIEgxD/Xol/6Op05XnVNZorAXkoV4n8L0c
         /8Vl8Xhywv4mMVHaaX5lzcMZORRzF2EiuPu5CLBkpL22Srr21YAVDbcHNdkhsrtr3Wei
         CcIWN9Cb9yWXv1kY446l3bvLm4WDliWT+wvPr/GpHP9LKuDG59/q0tOqbcmc0Z2nI4ad
         6XGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833099; x=1797437899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CPz8igmP/L8XRuN2eJS8q6RJLa3jiRDg4xpgJeEVko=;
        b=EFjbXFt8iLqKcRbuVxP/hxp9eOaURIE3M7wdRSmSNsKc6XMlQr4yzBXXwe0f13b1Zt
         HfyuoOLPzYa3KqwWSz5+zbZMKYySmkeygRLpFDhv8+XENAEFbZIh1LUopeZvrChKSFFP
         Zs/OiyuJF0wv53r3VdDfxlWTMOhMq180tPPO1LnZdlukfAoPvISZ3w8IXaNOpP+8nDFr
         lfbn6XiEhSLfT8isFJXbJarqyXU1zvKrojgyfeC1DhgM6usFVPcqBB7ONfZREMAjdCPA
         qKHjB+eNYAj1lBSox4EyAeuTSxDuQ3SpL7OmUjDfbW5ybbSM9V+kDUrHeV/kv67QZjGq
         1sUA==
X-Gm-Message-State: AB4q+uGdIFylpwd+VNJ1uljbYNTpZGrKsdFlJkq6nRzbj+VGtllpIrjk
	3+HhI9aMYku0bxoBpMpX/roH6hzVQDukErlOSmqEN+trU/Xx/4lc/e4AsTgtFpd/h4Qmy8CZHQY
	fENsiCEmXg1Fh6zn7eSQ9uBCSP88vfmY30BTgH+fQUbdS/nmRzj+RZXIMeSMZF47wBF36
X-Gm-Gg: AZFdTZexL52Nzu25FWydqmxnEuS9zc8cOHMDRpRn95BnJyVNfRbWFcEPUCW3l5q1UP2
	hNSVoMRcDelgAv0G/6oufsauVRlIY/Dg14viqFSRfOT2D7WyXgbWxd2/Hu/FvmrcUonj4J414ez
	N4F7+6fG0H59Zwe6e+eiPPkNRUe/gO+1NTG8iL6Xu2kHJrQfJP264JFia/2T2q1Hycd8XUspqns
	NH2Ej4oKHegsOwxsu8VTQUtVmDbcp+r/O8P1lzGKF8R/Lfuz7haPm1Fqj/8/5bjSpD3yiIJ7juV
	C1enLo3mJZszscvvxDdPBcmfWAVrhDuZAg9f1//fEgUxPzUKI/cbtiXkl7mU98pJ4SGfnlR756A
	LHYVp04N6G0CT84LIdepWB5HsjGu83mu4NsfA/Hp34tTzPilWKXfQNgYTaDFbpZqGFhU31g==
X-Received: by 2002:ac5:ca88:0:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f05669f0d9mr837819e0c.4.1796833098816;
        Wed, 09 Dec 2026 08:18:18 -0800 (PST)
X-Received: by 2002:ac5:ca88:0:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f05669f0d9mr837784e0c.4.1796833098335;
        Wed, 09 Dec 2026 08:18:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm93171666b.14.2026.12.09.08.18.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:18:16 -0800 (PST)
Message-ID: <3ec880eb-778c-40d6-ae46-9397203d8197@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:18:14 +0100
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
Subject: Re: [PATCH] phy: qcom: qmp-pcie: Fix missing shared
 vdda-phy-a/vdda-pll-a votes on Nord
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
References: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-nord_rc_fix-v1-1-2cddab95b91e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197f4b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hqn5yQeVpC0gjNzXLp8A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: mJgjX9CazgzsUXJuXrPluxz90tWVsmq1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX1OSP1QhRHRA/
 dg1BiwjirPEz+RAJDl49JCNldGtH0PMbeUfumXv8qacAy5Pvr3CHJVhpzkkjAxdCu5ncsWWltu6
 GpGL2fd2yOno6Ht2bV8cZza4BEwq5oKM7xFpuQOvP4QUoliiW74WFwX2NeXMCrkuVAzTqaKc6yz
 6NiAumroe4DyvPiZmhDSYtOafqQmPMCfsjza22HyXCe1xYaJgCHrk7H+o2KIOiT3lOoJ57Zltyq
 whtDYVWMAnMDJj1wrT/IwGO3yfOE8/WNdfJXFWY1EQPpf8EGbKGlM9P0V5OiR1tf5Pi8HUcWGf+
 Gh5VLR3ZUiD9gDe6/tJnb2HF7ZByMJxaYzPetLJx/EFwF671LnGei/7W7qndQ/JPT6Z0cJBCcGK
 NDjymznTo403JTKY7umh2Tza+T/rAd6SKx8xuey2Qt3Dh/Dl8dbfKgBkG8u6xrAJjzwSG6InAvM
 E1Kv81YHPQivJo1fKhQ==
X-Proofpoint-GUID: mJgjX9CazgzsUXJuXrPluxz90tWVsmq1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXyiZeYp2Yj5UD
 vzne5evJ9b8u0RZGuxut8f8UyqjK9djpTZkkWufKHZ0Vkv5qI7CsSXKJ4xzJ/vOQ7eKusHKsmcz
 6XibLHzdiq5ic96UKO0YGIK8KCekz00=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/27/26 10:49 AM, Hariharan Sreedhar wrote:
> The regulator lists for port B, C, D, CD and BCD only contained the
> per-lane vdda-phy-x/vdda-pll-x supplies and never included the shared
> vdda-phy-a/vdda-pll-a rails that back the common PCS/common block.
> 
> When a board enables only ports B, C or D (or a combination that does
> not include port A), the shared vdda-phy-a/vdda-pll-a regulators are
> never voted. The PHY common block, which backs the DBI register
> space, is therefore left improperly powered. Accessing the DBI
> registers from that under-voted rail during suspend/resume crashes.
> 
> Add vdda-phy-a and vdda-pll-a to the port B/C/D/CD/BCD regulator
> lists so the shared supply is always voted whenever any of these
> ports is active.
> 
> Fixes: e397c8507e36 ("phy: qcom: qmp-pcie: Add Nord Gen5x16 PCIe multi-PHY support")
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
