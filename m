Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126807;
	b=m00AUgQZY5IzgKIvCvhB5z5YlplmqnCcy5OzJyQER0yBJGMukDaN2UV8N8zhf01l9QXk
	 ++gB5rp597BneiX7LI68trSJ6yd3RJ/co1bBkJun/ELVqQff2GjQ+Q0lhc2itFI9SsadC
	 UC5WZiuA2acpO+pokykxUOoK0UuG8YpUqpWCR2/ExRNox/hLcJDxazT+IZa7dyrmJrNEI
	 Ipdb5/v9KXITRkSnV0/00Yde7J3YZWwKdjMZR2Voxr6dxz1ONxNjmf7EA5GIaKf0IQ2yM
	 grEbCZx00NQt4wram0QwaOjqR+iVMepOthQwhpeoifVtg5X/3LJ634q8y/4cpX3PUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
	b=WR3lWRIactcvRsgXDcOdlmX7pClOw7j1fM6lOpojmexHNGn+41W1NwnInZbiePyQ1GKB
	 L2gXONoKreJvEpzAdEg7fXJHXhQQDPNQxqwv/8lBOjnqN5LwM9q4JCEit4w3svKkM9uyx
	 x10Wb297x5bvj2PztvFaeAj8zqrWO1vwNpCNXyn3ynl2Sz+VqZk9e9kJQ0L0p28krQ9TK
	 Ml3CeSW+EBtpUplixhyf4QQ03nOGqZ+6QHs5jdW/6WhqOROiI5y5P8dYz37UFNZWrQ87/
	 xIBQtNkHE//lccJAROAkJWlvNdXJnUIQ3ATGT6KvnjsSFP/PHHpzjyckiIqZgAE1Vjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F72D606A68D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F72D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4lWRbrh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kv9RLVNv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsRBp3716859
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=; b=l4lWRbrhRgqjazuM
	DdIsOQXKeZgoqMwOLUU3kk9IvVYLk1myM+FR+Jo8gf3cBqI+BQpaAeOlFQM1ShMw
	f+vL/xSac7RZwVlLEfsHG/yCLKJ0PEB7GvG9WnaNB5cnU2bTF2Ah7SdBThgUWwXa
	YWRyynx3MMkcvBuQlt9Zwx35O0DjAZlGACaJWrd9YQDS9TZ5FWV+Nb7zV+Od2myV
	SfHEjYdgyM2/Z8QGdHVxDA2y/1ugNpBvjFRI+0W4IQuqzvwFmv8093wRoFu+YKKa
	Er2NN9j5jzcKrDnHFKBQqHQFM/GxcnPjPm5+yBw37iAkhkm+DvORpAi4GV68dEJt
	7ZWEnA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw788x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:06:45 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3030bd581so160811697b3.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126805; x=1796731605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=kv9RLVNvIFhzWrJV+QAMwHTnHPRaX0xpmm6xyEirCxxMF7eWa3MoVVa0iAcM7GsWhX
         U/8MDS7dcNPKZ7bcYLMP3Bux4VRovFv+QXc77dcfY8yLUCdMhbmXV9UZV61v4aV/H8aH
         ouWsx9//99/aCgLrcMGalnCKhyPfkZqM/LhcDk9wJ424L3OJX0R8D4TKmOsowL0e9mQX
         UqJDKbTQkcPJe5GwRpyrhPc5jtK3zHcNU7wAICTQkAQvXTq/kS+56hFeiEbgHh8uAULV
         nvziC2D/SAlvhV7T84cAq3weh/fBXOgapPSwXVjVvO6yXHXxy7FqRVXDRTr0X1Ud52Tk
         Cc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126805; x=1796731605;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Me+o5eqemxO5yoLsNWAJQITZZmJQAinb/OR6g3UUuWA=;
        b=OZNuk7Tci7ezyZkRSo8EyzGEE/WTj25OAizdmWb3uTlZORmro4AxIcyrPLFGNxt0RQ
         9XMuwOJCsj8tl8yaBqHosetIUCcPR26U+MZKpr0F5jW/ZPz+86jRa90IVHQ4ipiZ6lx5
         5NQC20NF5P/ccb5FzHtzFnlxqoWMlnFwI1AzuxUKuA3lMfM3yvky291PLMnWrLsLcyK/
         DRV0arpoZKpiRZhNB76g+TosN/J+8cZ7O38+DCOoNy96KhqLiLfGx3Zsbo/lLqo/58nx
         2m7p6ak8xgJqL21MMWZgBsuXwpJ/IkbT1CkiMAKXmYwh6NRxrG01TEBS9KG0DuRgYupu
         dTgw==
X-Forwarded-Encrypted: i=1; AL+hErHUlM3XvGAD3Pj4GWkmCQi/hVr1V5TrJm+Bffi+Zoah8YzWP1DL4uqQkWuS9Bbdgqm+BYLfOsUu3W7SkCq+@vger.kernel.org
X-Gm-Message-State: APuU4Z8bBXX/OTjsLBPFYoyXgSTVulccd0vuc8Li2Zn5wLn6rklwCvU4
	lZ3JVCvGQw5vjdp0QTgP/WYMJVpd8OR0VOX8i/knFd4ZRUyCnj21vORfdGgFMwhv0EiTeYCd2lG
	rvhNkHGsVOxyVeVPso2Y/of8IbvXNRw2eOMeliXRLvJVVguXPw58Wbl82mjZ1p2AuO5jN
X-Gm-Gg: AZFdTZdORoKkDT1VenyALlh5W6rUuahcbA8y14U7/bm55nT0Pnewp6Md14DMwqCbvWK
	XDzBs7L5TnBz7OfYINVozhn05J5dEnaobrfvIG17NNgEe4qyo6yy1G1Iup69pMI7zUC8NpcWASk
	fCoUdLqckEJL2x1RWqI74j+gKDQZWKJJi2mvPKyNKjkXwU/yhHvBE/TrLMWaKdzl6Txb6QBKdKv
	vLytsqwRTinn3W5LzOXfo9zlEM6hJHVxX8qZI7UO2MqHaVw7moxVShMWkbBOpKMwEZvEDxXTEjS
	JZAXIbwOxeI1ehUpBekNpL6D4X473oqH84aejjF0wZy9YBIWycJo+oN2dCJoi7LPpJcCsTep8aS
	dlJJqQSdnU5/gVqPdz9h5XuXBPNpbHNF4jkfPyXybDD7bmCet/5O1xOhx4zKCpxZGDbjYLRspJW
	ao
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620137b3.48.1796126805491;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
X-Received: by 2002:a05:690c:dd2:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b5bc5c51efmr28620017b3.48.1796126805067;
        Tue, 01 Dec 2026 04:06:45 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm73187904f8f.11.2026.12.01.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:06:44 -0800 (PST)
Message-ID: <e10d380d-8d05-41a7-a369-092cee4388ac@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:06:43 +0000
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
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: Mark Brown <broonie@kernel.org>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX/azoiHv3wAeS
 VlYx3tlSF1SKNTSmUXxqTtgYPYoW9MNkPo3A24JAD0vhq1pOYFZ/7XbpZZ2Srrqie5yX5OxbR/w
 +9YzbqlGXY+pLRhjFb77HKEQxsWDgOHW6LfpA9k/Pz7pUCOBiQnwKsYLktspKPby0hS8GUQFWJz
 BRO7Ptc9s+NlmcK5D+gpO8uKX35GygUw5cEyPA/nCwzYwRFc1BZfa5zHHRpvQZxItYVMD3RleLa
 d+5WL7OC4LdbTWT0IrWb0XEKZOEu14J9Jnanx9dqME4Hgw/+gSAcmknbQNIUPpK/xQV8HPahiOI
 8Cm+tQJ3ZBxEXlnuouAir1qIRK+HTeere/UhW85JqJLiyGEyogg8B3GcASl2IsvqtOirag0uVqx
 tvELkCnnoaKMGtrYd56iV6VIwTJBQY8E8bFCRzLh/+zGc1H4QifsgLLwi1C87ybWZ7WPirSGhgi
 VMZYRI7YNNGYXj9gvCA==
X-Proofpoint-ORIG-GUID: qW85p42rY-ajbU6hWLAb9NchDGMWPNP5
X-Proofpoint-GUID: qW85p42rY-ajbU6hWLAb9NchDGMWPNP5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OCBTYWx0ZWRfX7IsJ3/kNH6U5
 AkUOgJdo32uIeVF/+YRPOb7arn2SJCGUKZboMNeikS15pIpb4flGoOzbdR/qCrdMd6Lw5ocUK2o
 FapR8181KCftEdd4DjXvKqqNTDcDloQ=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eb855 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=tgImvmuW8_RmQlDDFqEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010048

On 12/1/26 12:04 PM, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
>> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
>> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
>> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).
> 
> This doesn't apply against current code, please check and resend.
Will send now.
--srini

