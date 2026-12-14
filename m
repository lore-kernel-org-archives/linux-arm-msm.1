Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262917;
	b=ClXIiIzhXWNl/HWdXTom/zCQ89ikgdW8E0r/kLb8cZ8rwL0aNzne4MkK0rd8q7JeWcQt
	 L8H9J1FQ1Aa0pGiGGQ79zW1R2w+HfJAnr+9lMHfxIvQgXrQhRNmDlRlg8jzE9LTa+qUe5
	 0BVlM2Nx5//K+6naaAT+1O30Af+vfqii/YT1zHx+HIUDX32NEAKOTGleyaVXsJ1o/9eIy
	 RncfZ3wfb5/GdyTK/OL414XgVFw5cjFfX6cPxyKYBUe+EAP5FtUbjAcQ5jEC4MuQT+B8p
	 xEJ1CXbfc7dayBBU7nRaMdLCRyN+jL42bFKDW/HRJSynpKA5nQ1oedVYAghCs/xuvtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
	b=OeDEpElCovKzne4PcZOw7+e5r0Ri42nsIIKFu2TwXE0MewFEZdsilwNYumO87WaA0g0A
	 vNUglhoAMcoWA6hBfqSGlxZ84CS0idn5Ud+qoGzOVLM/xMLLOX3ftWc4YYBY2P39uZVLC
	 zYhM0kf5KMZA3Xqo83NZzTEL12upec//dC48ojEi5VzIc5YCrfozn5P8Uvu7GNdb3NGEa
	 bM/lsTIiJg3pW8AKKo9gQsGhgfiyGZal6xJX83e9KHMNZ/O+o9B9a1uk4ZJGVe7yzx1rb
	 AfK+wHbp7t3Zg3vIr+naKQTx2rkZuAKXI2Xukg+NiBIU34DhFiERzwF8Rs41JwCw9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OlvcBGt/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X0dIsofh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E8F606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OlvcBGt/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X0dIsofh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk2M51530298
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=; b=OlvcBGt/T5EIdLJ3
	eULXWMRdODjCn/5cVwORZ78LR4fHkWM7BJYlQHho8VMv9KK6Xoz0ej5Ow4GezvZ6
	5vnoKOCI+LApkPynSypBzoW2d4R+1lRmTonQrcnVK3LKAvngMVSl/79F0Z4MG3Ep
	mkrioYyxPEpb993aQkROaWfh4HpBiK0GAkhocx5few1rLTVMZZfTZiXjln8mGned
	4c4iMJ/sFdGuF3Zv/TVkwOva9/vHLXT9HZ/VGyJZhuXNuXpBzAVRfcwP/d00IPOJ
	ocBE8iKcYRM1LAIhRSFL7+7+k0U1uh0QWz2sC73SM3LW6sozYW3QrR4VyTUskfZP
	GB09jQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f92a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3096414a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262914; x=1797867714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
        b=X0dIsofhh5euPbQ2yy+17eu2nhwY5wUtHxL7TftAuPVrDubxARRgi9EADdjUcEd7hz
         sZYGM5NZ7E+W6sOv/qBhWokUzdy//1AoXdBtIBFd8WM7xkVy7KEsFWWsJ4CQgqujVO6W
         t/a3orxDSnYf1RzEtZASyay/XfykvqFudp0xnJrZA0snIhr214xIX+kyNlOH5XkSVB1p
         S4EGH/sy4QlYESiZepiBm5XUYsvtdS9/O+4++tW+st7rMecdpKP31wZsZT8+PR2tnsHr
         LgDdtiXBJtDKErFsBT3o+xPkD/CCFLH5ybQQ1Ukqp6t3G2cuvZYBiNzFjytOCLgIWbTJ
         FgWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262914; x=1797867714;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
        b=okxghlTIlodXu9Ojj1pjy/CkiEOtB1Dr4zbaRecQwJ03y7tKZ2z0M+eoU4zBbGC1J+
         dldK+G8PaLbLhLWgmyR5ZfGwRgdt+TM1eVSd/ty1XcuBQekuMwmwL8IvQPR+zQQ9qFv1
         kt2xGcR6RjzXhzo23BX0Ewgg77V1C9XwGZnbOdYYO/hfvrpi9u8BaNWBVa6k2zptfeTI
         y1tptNWEooX1+DbFnl4OQM0TeOMv0EbO1irmz9TP/jWaPi9yzllmyfB9rM4/yc96NZDT
         Vr41fGLTLpw7CYR4gfYQNDUKpJVt0C7XYrmg3aCSoPpXIAgvmf+64md3sWv3Si+vU+KH
         qVCw==
X-Forwarded-Encrypted: i=1; AL+hErFP2WdgEWxP2GWCGK7rRj3Ddr+vIDPnTQkPZKWsp7FJFpC24NJQgWkdutQGQyeaJiuTBSH+59TYKosyJHHr@vger.kernel.org
X-Gm-Message-State: AB4q+uEL7XtTr6BI4l2Wl96Z7vM4YM64cbHR8FDdJjP4beVZIvnPa9I+
	QdWxR/O/150rWHAbcAMXoqzcyyt0gYxvXsSyC9GGE+o+EkCDXx4ND/MsIvPctZCNUQDMgng8J9c
	P1IOcbJ4L0W17cxLzX+nGps9RhAALs0c2p4GrPZ4ifRVPTtqeqqqq9kv5JSKLkiEKS02V
X-Gm-Gg: AZFdTZc7uIL1CE8F23h6/ls0XB64Qi1ZrPY/32hEIiFTw+fHDIG3dZ0I/tYGi8doOEi
	76UUYaDT15y2WrmkPLkXC55UV8UMbvtBbwgG8aLcSRwRyhg6T1EaAWdoL/wjmy89SeMaAowqe2t
	qL6negtwg7hoXR5+9DTWKyNWsm87pDCrf1djaALAhX4I820XVc1ujvwUfCQV8wOwPS3ugXJNg44
	J/fgVu0uZR1/sK9jwfFpdlCirhaneYSrD71W+orBnJ/xFGF3Gx0smTMOwUFbDLrtyF/cyHtTLvk
	D/7iCpA0vX3o2OTPube+Y79z68DB97kMy9x7pLLXlYEbIJ5bQiSTLuwfRF05tEsKbwuY7FbyaBP
	B/fFcTw5c/MdAt5b6h4gGkKB0H6Hov1/NisKcG5YSPyj92nfmnKqfRUHJ4SWsbq73/OnyoE6sPX
	E07OZjv0k641PhWvI3fcvnBWatvokCGsl3ZnMBwTWu1bOYMUq/vE+81zxt7585
X-Received: by 2002:a17:90b:5106:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b8ea010409mr4905148a91.55.1797262914351;
        Mon, 14 Dec 2026 07:41:54 -0800 (PST)
X-Received: by 2002:a17:90b:5106:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b8ea010409mr4905124a91.55.1797262913797;
        Mon, 14 Dec 2026 07:41:53 -0800 (PST)
Received: from [192.168.1.66] (10-35-238-49.southernonline.net. [49.238.35.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b29b9sm3971736b3a.16.2026.12.14.07.41.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:41:53 -0800 (PST)
Message-ID: <9e426d3a-1601-4215-a922-99f33ec5e03e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:11:47 +0530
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
Subject: Re: [PATCH v2 5/6] dmaengine: qcom: gpi: Add QSPI protocol support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
 <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
 <ayAI4tXPP59fyYqi@SMW015318>
Content-Language: en-US
From: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
In-Reply-To: <ayAI4tXPP59fyYqi@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9djWfy3siP7Z
 qu8onMJ0mfcaWTbl0iqLbLlB25D6mmHiIDezSmmgBcoSZm8MWNGtrI1SVyfk3o5T9iuHMM3UhCI
 AHj7bkN09RSVCZBEaEBZPrI3A4BOh+GHmEkqo30Rm9Ws//u95ZmnIxEqZ3R+Wx4fsYLeee3+No8
 XkyHl0ETza8T6MJZnTSIInK26QNYSq8P8tQi7pK3+RP9YWglnHx86P14SBfRxkBp38dTNAJBThr
 ZlaruAx7LNcCmxlY0iGM9ISm0FZUHBPw0L8u2oHQohv+cQpYFZGMR5OwOMJOpVT9grYlhTPGjKh
 EVyATbMtPVS0FRb1WJLWrEsxJ8fetHh1JigBhGH8dN+YGE4cqpCA71kfOW/npfr6lmds5x52Akh
 uEU9qgBvzc3DREVRWS3hJ0PmBFJEsSC2D01lz9FL9jfN+csQzMQ3AT57ML94PgGoFdwMESiI0SY
 1UTw/8/ePM5HbBSbJ0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXylNMUCP5Hyga
 ASfukjOncW4r6mDUPQvfoqhdkpmG/E/qKRgUQ0HCDd2YCUvxUNZGBCzCmsTwqq8yeYcVGaDkMqL
 dYPVLxsTk9Ugq/eyQNSTHOVX3Pj5b44=
X-Proofpoint-ORIG-GUID: uUawJIqmcZYFle84TL40KTKqJaA93W11
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200e43 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=7VhZEwCptKl/ZUI7E4EItQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qvJQ2JkzGgkyazI-Md4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: uUawJIqmcZYFle84TL40KTKqJaA93W11
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062



On 12/14/2026 8:48 PM, Frank Li wrote:
> On Mon, Dec 14, 2026 at 08:39:34PM +0530, Jyothi Kumar Seerapu wrote:
>>
>>
>> On 12/4/2026 3:18 AM, Frank Li wrote:
>>> On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
>>>> QSPI reuses the SPI TRE format but requires protocol-specific handling
>>>> for GO TRE fragmentation, transfer mode selection and dummy cycles.
>>>>
>>>> Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
>>>> encoding 9 when programming the channel's SCRATCH_0 register. Retain
>>>> the DT identifier for protocol-specific driver operations and leave
>>>> the existing SPI, UART and I2C hardware mappings unchanged.
>>>>
>>>> Add QSPI support to the SPI TRE generation path and extend
>>>> gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
>>>> dummy cycles in CONFIG0 and select the QSPI GO format for single,
>>>> dual and quad SDR transfers, preserving the existing SPI encoding.
>>>>
>>>> Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
>>>> transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
>>>> commands so clients can wait for both DMA completions.
>>>>
>>>> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
>>>> ---
>>>>    drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
>>>>    drivers/spi/spi-geni-qcom.c      |  1 -
>>>>    include/linux/dma/qcom-gpi-dma.h |  6 ++++++
>>>>    3 files changed, 32 insertions(+), 7 deletions(-)
>>>>
>>>> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
>>>> index f2a2f653cc0b..59d9a393120e 100644
>>>> --- a/drivers/dma/qcom/gpi.c
>>>> +++ b/drivers/dma/qcom/gpi.c
>>>> @@ -36,6 +36,7 @@
>>>>    #define TRE_SPI_C0_CS		BIT(11)
>>>>    #define TRE_SPI_C0_CPHA		BIT(12)
>>>>    #define TRE_SPI_C0_CPOL		BIT(13)
>>>> +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
>>>>    #define TRE_SPI_C0_TX_PACK	BIT(24)
>>>>    #define TRE_SPI_C0_RX_PACK	BIT(25)
>>>>
>>>> @@ -48,6 +49,10 @@
>>>>    #define TRE_SPI_GO_CS		GENMASK(10, 8)
>>>>    #define TRE_SPI_GO_FRAG		BIT(26)
>>>>
>>>> +/* QSPI GO WD0 */
>>>> +#define TRE_QSPI_GO_FRAG	BIT(22)
>>>> +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
>>>> +
>>>>    /* GO WD2 */
>>>>    #define TRE_RX_LEN		GENMASK(23, 0)
>>>>
>>>> @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
>>>>    #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
>>>>
>>>>    /* Scratch registers */
>>>> +#define GPI_QSPI_PROTOCOL_ID		9
>>>>    #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
>>>>    #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
>>>>    #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
>>>> @@ -482,7 +488,7 @@ struct gchan {
>>>>    	struct virt_dma_chan vc;
>>>>    	u32 chid;
>>>>    	u32 seid;
>>>> -	u32 protocol;
>>>> +	u32 protocol; /* DT client protocol identifier */
>>>>    	struct gpii *gpii;
>>>>    	enum gpi_ch_state ch_state;
>>>>    	enum gpi_pm_state pm_state;
>>>> @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    	u32 id = gpii->gpii_id;
>>>>    	u32 chid = chan->chid;
>>>>    	u32 pair_chid = !chid;
>>>> +	u32 protocol = chan->protocol;
>>>>
>>>>    	if (send_alloc_cmd) {
>>>>    		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
>>>> @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    		}
>>>>    	}
>>>>
>>>> +	/* Translate the DT client identifier to the hardware protocol encoding. */
>>>> +	if (protocol == QCOM_GPI_QSPI)
>>>> +		protocol = GPI_QSPI_PROTOCOL_ID;
>>>> +
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
>>>>    		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
>>>> @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
>>>>    		      upper_32_bits(ring->phys_addr));
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
>>>> -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
>>>> +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
>>>> @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>>>    		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
>>>> +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
>>>
>>> I can't understand why need put these control dwords in dma engine drivers.
>>> Suppose it should be prepare at slave side, then pass these information
>>> at prep_sg or other dma APIs.
>>>
>>> A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
>>>
>>> These implement is also many years ago.
>>>
>>> May use struct dma_slave_config's void *peripheral_config;
>>>
>>> Then use new API dmaengine_prep_config_sg(), which combine config and prep.
>>>
>>> Frank
>> Hi Frank,
>>
>> The GENI SPI driver already supplies the peripheral settings through
>> dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle
>> setting to that existing interface.
>> GPI hardware consumes these settings through CONFIG0 TREs, so their
>> hardware-specific encoding remains in the GPI driver.
>> Converting to dmaengine_prep_config_sg() would also affect the existing SPI
>> path, rather than only QSPI.
> 
> It becomes more hard to switch after add more options. Convert is not
> difficult as what you image. Try it.
> 
> Frank
Hi Frank,
Understood. Are you expecting the conversion to 
dmaengine_prep_config_sg() as a prerequisite patch within this QSPI 
series, or would a separate series be acceptable?

